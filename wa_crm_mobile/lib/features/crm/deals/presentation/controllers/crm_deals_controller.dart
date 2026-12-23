import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_params.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/state/crm_deals_controller_state.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/screens/crm_setup_screen.dart';

export 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/state/crm_deals_controller_state.dart';

part 'crm_deals_controller.g.dart';

@riverpod
class CrmDealsController extends _$CrmDealsController {
  CrmDealsRepository get _repo => ref.read(crmDealsRepositoryProvider);

  @override
  CrmDealsControllerState build() {
    Future.microtask(() {
      loadInitial();
      loadOwners();
      loadLostReasons();
    });
    return CrmDealsControllerState.initial();
  }

  Future<void> loadOwners() async {
    try {
      final owners = await ref.read(crmLeadsRepositoryProvider).getOwners();
      if (!ref.mounted) return;
      state = state.copyWith(owners: owners);
    } catch (_) {}
  }

  Future<void> loadLostReasons() async {
    try {
      final settings = await ref.read(crmSetupRepositoryProvider).getSettings();
      if (!ref.mounted) return;
      state = state.copyWith(lostReasons: settings.lostReasons);
    } catch (_) {}
  }

  Future<void> loadInitial() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final pipelines = await _repo.getPipelines();
      if (!ref.mounted) return;
      final defaultPipeline = pipelines.isEmpty
          ? null
          : pipelines.firstWhere(
              (p) => p.isDefault,
              orElse: () => pipelines.first,
            );
      final pipelineId = state.selectedPipelineId ?? defaultPipeline?.id;
      state = state.copyWith(
        pipelines: pipelines,
        selectedPipelineId: pipelineId,
      );
      if (pipelineId != null) {
        await loadPipelineData(pipelineId);
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  Future<void> selectPipeline(String pipelineId) async {
    if (state.selectedPipelineId == pipelineId) return;
    state = state.copyWith(selectedPipelineId: pipelineId);
    await loadPipelineData(pipelineId);
  }

  Future<void> toggleView(bool isBoard) async {
    state = state.copyWith(isBoardView: isBoard);
    final pid = state.selectedPipelineId;
    if (pid != null && !isBoard && state.listDeals.isEmpty) {
      await loadPipelineData(pid);
    }
  }

  Future<void> setStatusFilter(String status) async {
    if (state.statusFilter == status) return;
    state = state.copyWith(statusFilter: status);
    final pid = state.selectedPipelineId;
    if (pid != null) await loadPipelineData(pid);
  }

  Future<void> applyFilters({
    required String status,
    required String? ownerId,
    required String? source,
    required String? priority,
  }) async {
    final statusChanged = state.statusFilter != status;
    state = state.copyWith(
      statusFilter: status,
      ownerFilter: (ownerId == null || ownerId.isEmpty) ? null : ownerId,
      sourceFilter: (source == null || source.isEmpty) ? null : source,
      priorityFilter: (priority == null || priority.isEmpty) ? null : priority,
    );
    final pid = state.selectedPipelineId;
    if (pid != null && statusChanged) {
      await loadPipelineData(pid);
    }
  }

  Future<void> resetFilters() async {
    final statusChanged = state.statusFilter != 'open';
    state = state.copyWith(
      statusFilter: 'open',
      ownerFilter: null,
      sourceFilter: null,
      priorityFilter: null,
      searchQuery: '',
    );
    final pid = state.selectedPipelineId;
    if (pid != null && statusChanged) {
      await loadPipelineData(pid);
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> loadPipelineData(String pipelineId) async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final results = await Future.wait([
        _repo.getBoard(pipelineId),
        _repo.getStats(pipelineId),
        _repo.getDeals(pipelineId: pipelineId, status: state.statusFilter),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        columns: results[0] as List<CrmBoardColumn>,
        stats: results[1] as CrmDealStats,
        listDeals: results[2] as List<CrmDeal>,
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

  Future<CrmDeal> createDeal(CreateCrmDealParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      final created = await _repo.createDeal(params);
      final pid = state.selectedPipelineId ?? params.pipelineId;
      await loadPipelineData(pid);
      return created;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<CrmDeal> updateDeal(String id, UpdateCrmDealParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      final updated = await _repo.updateDeal(id, params);
      final pid = state.selectedPipelineId;
      if (pid != null) await loadPipelineData(pid);
      return updated;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteDeal(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteDeal(id);
      final pid = state.selectedPipelineId;
      if (pid != null) await loadPipelineData(pid);
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
