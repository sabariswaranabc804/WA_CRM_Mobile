import 'dart:async';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/campaigns_controller_state.dart';

part 'campaigns_controller.g.dart';

@riverpod
class CampaignsController extends _$CampaignsController {
  static const int _pageSize = 30;
  int _requestId = 0;

  @override
  CampaignsControllerState build() {
    Future.microtask(() => loadCampaigns());
    return const CampaignsControllerState(isLoading: true);
  }

  Future<void> loadCampaigns({bool refresh = false}) async {
    final reqId = ++_requestId;
    if (!refresh) {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final repo = ref.read(campaignsRepositoryProvider);
      final items = await repo.listCampaigns(
        ListCampaignsParams(
          status: state.selectedStatus == 'all' ? null : state.selectedStatus,
          limit: _pageSize,
          offset: 0,
        ),
      );
      if (!ref.mounted || reqId != _requestId) return;

      state = state.copyWith(
        campaigns: items,
        isLoading: false,
        offset: items.length,
        hasMore: items.length >= _pageSize,
      );
    } catch (e) {
      if (!ref.mounted || reqId != _requestId) return;
      final msg = e is ApiException ? e.message : 'Failed to load campaigns';
      state = state.copyWith(isLoading: false, errorMessage: msg);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;

    final reqId = _requestId;
    state = state.copyWith(isLoadingMore: true);

    try {
      final repo = ref.read(campaignsRepositoryProvider);
      final items = await repo.listCampaigns(
        ListCampaignsParams(
          status: state.selectedStatus == 'all' ? null : state.selectedStatus,
          limit: _pageSize,
          offset: state.offset,
        ),
      );
      if (!ref.mounted || reqId != _requestId) return;

      state = state.copyWith(
        campaigns: [...state.campaigns, ...items],
        isLoadingMore: false,
        offset: state.offset + items.length,
        hasMore: items.length >= _pageSize,
      );
    } catch (_) {
      if (!ref.mounted || reqId != _requestId) return;
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void selectStatus(String status) {
    if (state.selectedStatus == status) return;
    state = state.copyWith(selectedStatus: status);
    loadCampaigns();
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<String?> launchCampaign(int id) async {
    try {
      await ref.read(campaignsRepositoryProvider).launchCampaign(id);
      await loadCampaigns(refresh: true);
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to launch campaign';
    }
  }

  Future<String?> pauseCampaign(int id) async {
    try {
      await ref.read(campaignsRepositoryProvider).pauseCampaign(id);
      await loadCampaigns(refresh: true);
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to pause campaign';
    }
  }

  Future<String?> cancelCampaign(int id) async {
    try {
      await ref.read(campaignsRepositoryProvider).cancelCampaign(id);
      await loadCampaigns(refresh: true);
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to cancel campaign';
    }
  }

  Future<String?> deleteCampaign(int id) async {
    try {
      await ref.read(campaignsRepositoryProvider).deleteCampaign(id);
      state = state.copyWith(
        campaigns: state.campaigns.where((c) => c.id != id).toList(),
      );
      return null;
    } catch (e) {
      return e is ApiException ? e.message : 'Failed to delete campaign';
    }
  }
}
