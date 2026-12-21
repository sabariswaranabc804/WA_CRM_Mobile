import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';

class CrmDealsState {
  final List<CrmPipeline> pipelines;
  final String? selectedPipelineId;
  final List<CrmBoardColumn> columns;
  final List<CrmDeal> listDeals;
  final CrmDealStats? stats;
  final bool isBoardView;
  final String statusFilter;
  final String searchQuery;
  final bool isLoading;
  final String? errorMessage;

  const CrmDealsState({
    this.pipelines = const [],
    this.selectedPipelineId,
    this.columns = const [],
    this.listDeals = const [],
    this.stats,
    this.isBoardView = true,
    this.statusFilter = 'open',
    this.searchQuery = '',
    this.isLoading = true,
    this.errorMessage,
  });

  List<CrmDeal> get filteredListDeals {
    final q = searchQuery.trim().toLowerCase();
    if (q.isEmpty) return listDeals;
    return listDeals.where((d) {
      return d.displayTitle.toLowerCase().contains(q) ||
          (d.contactName ?? '').toLowerCase().contains(q) ||
          (d.contactPhone ?? '').toLowerCase().contains(q);
    }).toList();
  }

  CrmDealsState copyWith({
    List<CrmPipeline>? pipelines,
    String? selectedPipelineId,
    List<CrmBoardColumn>? columns,
    List<CrmDeal>? listDeals,
    CrmDealStats? stats,
    bool? isBoardView,
    String? statusFilter,
    String? searchQuery,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmDealsState(
      pipelines: pipelines ?? this.pipelines,
      selectedPipelineId: selectedPipelineId ?? this.selectedPipelineId,
      columns: columns ?? this.columns,
      listDeals: listDeals ?? this.listDeals,
      stats: stats ?? this.stats,
      isBoardView: isBoardView ?? this.isBoardView,
      statusFilter: statusFilter ?? this.statusFilter,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmDealsController extends Notifier<CrmDealsState> {
  @override
  CrmDealsState build() {
    Future.microtask(() => loadInitial());
    return const CrmDealsState(isLoading: true);
  }

  CrmDealsRepository get _repo => ref.read(crmDealsRepositoryProvider);

  Future<void> loadInitial() async {
    state = state.copyWith(isLoading: true, clearError: true);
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

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> loadPipelineData(String pipelineId) async {
    state = state.copyWith(isLoading: true, clearError: true);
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
        clearError: true,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}

final crmDealsControllerProvider =
    NotifierProvider.autoDispose<CrmDealsController, CrmDealsState>(
  CrmDealsController.new,
);
