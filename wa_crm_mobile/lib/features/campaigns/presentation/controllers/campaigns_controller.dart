import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller_state.dart';

part 'campaigns_controller.g.dart';

@riverpod
class CampaignsController extends _$CampaignsController {
  @override
  CampaignsControllerState build() {
    loadCampaigns();
    return CampaignsControllerState.initial();
  }

  CampaignsRepository get _repository => ref.read(campaignsRepositoryProvider);

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  Future<void> loadCampaigns({bool refresh = false}) async {
    final page = refresh ? 1 : state.currentPage;

    if (refresh) {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final response = await _repository.listCampaigns(
        ListCampaignsParams(
          status: state.selectedStatus == 'all' ? null : state.selectedStatus,
          page: page,
          limit: 20,
        ),
      );

      state = state.copyWith(
        campaigns: response.data,
        currentPage: response.pagination?.page ?? 1,
        totalPages: response.pagination?.totalPages ?? 1,
        totalCount: response.pagination?.total ?? response.data.length,
        isLoading: false,
        isLoadingMore: false,
        errorMessage: null,
      );
    } on ApiException catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: e.message,
      );
    } catch (e, st) {
      developer.log('Load campaigns error: $e', error: e, stackTrace: st, name: 'CAMPAIGNS_CONTROLLER');
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: 'Unable to load campaigns. Please pull down to refresh.',
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || state.isLoading || state.currentPage >= state.totalPages) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.currentPage + 1;
      final response = await _repository.listCampaigns(
        ListCampaignsParams(
          status: state.selectedStatus == 'all' ? null : state.selectedStatus,
          page: nextPage,
          limit: 20,
        ),
      );

      final existingIds = state.campaigns.map((c) => c.id).toSet();
      final newItems = response.data.where((c) => !existingIds.contains(c.id)).toList();

      state = state.copyWith(
        campaigns: [...state.campaigns, ...newItems],
        currentPage: response.pagination?.page ?? nextPage,
        totalPages: response.pagination?.totalPages ?? state.totalPages,
        isLoadingMore: false,
      );
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void changeStatus(String status) {
    if (state.selectedStatus == status) return;
    state = state.copyWith(selectedStatus: status, currentPage: 1);
    loadCampaigns(refresh: true);
  }

  Future<bool> launchCampaign(int id) async {
    try {
      await _repository.launchCampaign(id);
      loadCampaigns(refresh: true);
      return true;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to launch campaign: $e');
      return false;
    }
  }

  Future<bool> pauseCampaign(int id) async {
    try {
      await _repository.pauseCampaign(id);
      loadCampaigns(refresh: true);
      return true;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to pause campaign: $e');
      return false;
    }
  }

  Future<bool> cancelCampaign(int id) async {
    try {
      await _repository.cancelCampaign(id);
      loadCampaigns(refresh: true);
      return true;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to cancel campaign: $e');
      return false;
    }
  }
}
