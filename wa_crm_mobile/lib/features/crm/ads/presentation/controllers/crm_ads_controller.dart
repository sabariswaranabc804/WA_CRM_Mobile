import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/ads/data/crm_ads_repository.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_params.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/controllers/state/crm_ads_controller_state.dart';

export 'package:wa_crm_mobile/features/crm/ads/presentation/controllers/state/crm_ads_controller_state.dart';

part 'crm_ads_controller.g.dart';

@riverpod
class CrmAdsController extends _$CrmAdsController {
  CrmAdsRepository get _repo => ref.read(crmAdsRepositoryProvider);

  @override
  CrmAdsControllerState build() {
    Future.microtask(() => loadAll());
    return CrmAdsControllerState.initial();
  }

  Future<void> setDays(int days) async {
    if (state.days == days) return;
    state = state.copyWith(days: days);
    await loadAll();
  }

  Future<void> setLeadStatusFilter(String status) async {
    if (state.leadStatusFilter == status) return;
    state = state.copyWith(leadStatusFilter: status);
    await loadConversations();
  }

  Future<void> setCampaignFilter(String campaignId) async {
    if (state.campaignFilter == campaignId) return;
    state = state.copyWith(campaignFilter: campaignId);
    await loadConversations();
  }

  Future<void> applyConversationFilters({
    required String leadStatus,
    required String campaignId,
  }) async {
    state = state.copyWith(
      leadStatusFilter: leadStatus,
      campaignFilter: campaignId,
    );
    await loadConversations();
  }

  Future<void> setSearchQuery(String query) async {
    state = state.copyWith(searchQuery: query);
    await loadConversations();
  }

  Future<void> resetConversationFilters() async {
    state = state.copyWith(
      leadStatusFilter: 'all',
      campaignFilter: 'all',
      searchQuery: '',
    );
    await loadConversations();
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final results = await Future.wait([
        _repo.getAnalytics(days: state.days),
        _repo.getCampaigns(),
        _repo.getConversations(
          days: state.days,
          leadStatus: state.leadStatusFilter,
          campaignId: state.campaignFilter,
          search: state.searchQuery,
        ),
      ]);
      if (!ref.mounted) return;
      final convRes =
          results[2] as ({List<CrmAdConversation> items, int total});
      state = state.copyWith(
        analytics: results[0] as CrmAdsAnalytics,
        campaigns: results[1] as List<CrmAdCampaign>,
        conversations: convRes.items,
        conversationsTotal: convRes.total,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  Future<void> loadConversations() async {
    try {
      final convRes = await _repo.getConversations(
        days: state.days,
        leadStatus: state.leadStatusFilter,
        campaignId: state.campaignFilter,
        search: state.searchQuery,
      );
      if (!ref.mounted) return;
      state = state.copyWith(
        conversations: convRes.items,
        conversationsTotal: convRes.total,
      );
    } catch (_) {}
  }

  Future<CrmAdCampaign> createCampaign(CreateAdCampaignParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      final created = await _repo.createCampaign(params);
      await loadAll();
      return created;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteCampaign(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteCampaign(id);
      await loadAll();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> recordSpend({
    required String campaignId,
    required String spendDate,
    required double spend,
    int? impressions,
  }) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.recordSpend(
        campaignId: campaignId,
        spendDate: spendDate,
        spend: spend,
        impressions: impressions,
      );
      await loadAll();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
