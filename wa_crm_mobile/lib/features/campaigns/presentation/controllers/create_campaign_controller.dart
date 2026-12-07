import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/create_campaign_state.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

export 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/create_campaign_state.dart';

class CreateCampaignController extends Notifier<CreateCampaignState> {
  CampaignsRepository get _repo => ref.read(campaignsRepositoryProvider);

  @override
  CreateCampaignState build() {
    Future.microtask(() {
      loadTemplates();
      loadAccounts();
    });
    return const CreateCampaignState(
      loadingTemplates: true,
      loadingAccounts: true,
    );
  }

  void setChannel(String channel) {
    if (state.channel == channel) return;
    state = state.copyWith(
      channel: channel,
      clearSelectedAccount: true,
    );
    loadTemplates();
    loadAccounts();
  }

  void selectAccount(ChannelAccount? account) {
    state = state.copyWith(
      selectedAccount: account,
      clearSelectedAccount: account == null,
    );
  }

  Future<void> loadTemplates() async {
    state = state.copyWith(loadingTemplates: true, clearTemplatesError: true);
    try {
      final items = await _repo.getApprovedTemplates(
        channel: state.channel,
        status: 'approved',
      );
      state = state.copyWith(
        templates: items,
        loadingTemplates: false,
      );
    } catch (e) {
      state = state.copyWith(
        loadingTemplates: false,
        templatesError:
            e is ApiException ? e.message : 'Failed to load templates',
      );
    }
  }

  Future<void> loadAccounts() async {
    state = state.copyWith(loadingAccounts: true, clearAccountsError: true);
    try {
      final items = await _repo.getChannelAccounts(channel: state.channel);
      final connected = items.where((a) => a.isConnected).toList();
      ChannelAccount? autoSelected = state.selectedAccount;
      if (autoSelected == null && connected.isNotEmpty) {
        autoSelected = connected.first;
      } else if (autoSelected == null && items.isNotEmpty) {
        autoSelected = items.first;
      }
      state = state.copyWith(
        accounts: items,
        loadingAccounts: false,
        selectedAccount: autoSelected,
      );
    } catch (e) {
      state = state.copyWith(
        loadingAccounts: false,
        accountsError:
            e is ApiException ? e.message : 'Failed to load sender accounts',
      );
    }
  }

  Future<Campaign> submitCampaign(
    CreateCampaignParams params, {
    required bool launchNow,
  }) async {
    state = state.copyWith(isSubmitting: true);
    try {
      final created = await _repo.createCampaign(params);
      if (launchNow) {
        await _repo.launchCampaign(created.id);
      }
      return created;
    } finally {
      state = state.copyWith(isSubmitting: false);
    }
  }
}

final createCampaignControllerProvider = NotifierProvider.autoDispose<
    CreateCampaignController, CreateCampaignState>(
  CreateCampaignController.new,
);
