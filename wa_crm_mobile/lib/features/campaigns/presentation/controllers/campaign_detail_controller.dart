import 'dart:async';
import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_template.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/campaign_detail_state.dart';

export 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/campaign_detail_state.dart';

class CampaignDetailController
    extends Notifier<CampaignDetailState> {
  static const int pageSize = 30;
  final Campaign initialCampaign;
  Timer? _pollTimer;

  CampaignDetailController(this.initialCampaign);

  CampaignsRepository get _repo => ref.read(campaignsRepositoryProvider);

  @override
  CampaignDetailState build() {
    ref.onDispose(() {
      _pollTimer?.cancel();
    });
    Future.microtask(() => loadAll());
    return CampaignDetailState(campaign: initialCampaign, isLoading: true);
  }

  void _syncPolling() {
    if (state.campaign.isLive) {
      _pollTimer ??= Timer.periodic(
        const Duration(seconds: 5),
        (_) => refreshLiveMetrics(),
      );
    } else {
      _pollTimer?.cancel();
      _pollTimer = null;
    }
  }

  Future<void> refreshLiveMetrics() async {
    try {
      final results = await Future.wait([
        _repo.getCampaign(state.campaign.id),
        _repo.getStats(state.campaign.id),
      ]);
      final freshCampaign = results[0] as Campaign;
      final freshStats = results[1] as CampaignStats;
      state = state.copyWith(
        campaign: freshCampaign,
        stats: freshStats,
      );
      _syncPolling();
      await loadRecipients(reset: true, silent: true);
    } catch (_) {
      // Keep existing view on background poll error
    }
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true);
    try {
      final results = await Future.wait([
        _repo.getCampaign(state.campaign.id),
        _repo.getStats(state.campaign.id),
        _repo.getRecipients(
          state.campaign.id,
          limit: pageSize,
          offset: 0,
          status: state.recipientStatus,
        ),
      ]);
      final freshCampaign = results[0] as Campaign;
      final freshStats = results[1] as CampaignStats;
      final freshRecipients = results[2] as List<CampaignRecipient>;

      ChannelAccount? resolvedAccount = state.senderAccount;
      CampaignTemplateOption? resolvedTemplate = state.template;
      final metaFutures = <Future<void>>[];

      if (freshCampaign.channelAccountId != null) {
        metaFutures.add(
          _repo
              .getChannelAccounts()
              .then((accounts) {
                for (final acc in accounts) {
                  if (acc.id == freshCampaign.channelAccountId) {
                    resolvedAccount = acc;
                    break;
                  }
                }
              })
              .catchError((_) {}),
        );
      }

      if (freshCampaign.templateId != null) {
        metaFutures.add(
          _repo
              .getTemplateById(freshCampaign.templateId!)
              .then((tpl) {
                if (tpl != null) resolvedTemplate = tpl;
              })
              .catchError((_) {}),
        );
      }

      if (metaFutures.isNotEmpty) {
        await Future.wait(metaFutures);
      }
        

        log('afjwfn $resolvedTemplate');
      state = state.copyWith(
        campaign: freshCampaign,
        stats: freshStats,
        senderAccount: resolvedAccount,
        template: resolvedTemplate,
        recipients: freshRecipients,
        recipientOffset: freshRecipients.length,
        hasMoreRecipients: freshRecipients.length >= pageSize,
        isLoading: false,
      );
      _syncPolling();
    } catch (e) {
      state = state.copyWith(isLoading: false);
      rethrow;
    }
  }

  Future<void> loadRecipients({
    bool reset = true,
    bool silent = false,
  }) async {
    if (reset) {
      if (!silent) {
        state = state.copyWith(isLoadingRecipients: true, recipientOffset: 0);
      } else {
        state = state.copyWith(recipientOffset: 0);
      }
    } else {
      if (state.isLoadingMoreRecipients || !state.hasMoreRecipients) return;
      state = state.copyWith(isLoadingMoreRecipients: true);
    }

    try {
      final items = await _repo.getRecipients(
        state.campaign.id,
        limit: pageSize,
        offset: reset ? 0 : state.recipientOffset,
        status: state.recipientStatus,
      );
      final merged = reset ? items : [...state.recipients, ...items];
      state = state.copyWith(
        recipients: merged,
        recipientOffset: merged.length,
        hasMoreRecipients: items.length >= pageSize,
        isLoadingRecipients: false,
        isLoadingMoreRecipients: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingRecipients: false,
        isLoadingMoreRecipients: false,
      );
      if (!silent) rethrow;
    }
  }

  void setRecipientStatus(String? status) {
    state = state.copyWith(
      recipientStatus: status,
      clearRecipientStatus: status == null,
    );
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> runAction(
    Future<void> Function(CampaignsRepository repo) action, {
    bool reloadAfter = true,
  }) async {
    state = state.copyWith(isActing: true);
    try {
      await action(_repo);
      if (reloadAfter) {
        await loadAll();
      }
    } finally {
      state = state.copyWith(isActing: false);
    }
  }
}

final campaignDetailControllerProvider = NotifierProvider.autoDispose
    .family<CampaignDetailController, CampaignDetailState, Campaign>(
  CampaignDetailController.new,
);
