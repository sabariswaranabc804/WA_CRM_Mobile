import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';

class CrmDealDetailState {
  final CrmDeal? deal;
  final List<CrmDealActivity> activities;
  final List<CrmDealTask> tasks;
  final bool isLoading;
  final String? errorMessage;

  const CrmDealDetailState({
    this.deal,
    this.activities = const [],
    this.tasks = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  CrmDealDetailState copyWith({
    CrmDeal? deal,
    List<CrmDealActivity>? activities,
    List<CrmDealTask>? tasks,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmDealDetailState(
      deal: deal ?? this.deal,
      activities: activities ?? this.activities,
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmDealDetailController extends Notifier<CrmDealDetailState> {
  final String dealId;
  CrmDealDetailController(this.dealId);

  @override
  CrmDealDetailState build() {
    Future.microtask(() => load());
    return const CrmDealDetailState(isLoading: true);
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final repo = ref.read(crmDealsRepositoryProvider);
      final results = await Future.wait([
        repo.getDealById(dealId),
        repo.getDealActivities(dealId).catchError((_) => <CrmDealActivity>[]),
        repo.getDealTasks(dealId).catchError((_) => <CrmDealTask>[]),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        deal: results[0] as CrmDeal,
        activities: results[1] as List<CrmDealActivity>,
        tasks: results[2] as List<CrmDealTask>,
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

final crmDealDetailControllerProvider = NotifierProvider.autoDispose
    .family<CrmDealDetailController, CrmDealDetailState, String>(
  CrmDealDetailController.new,
);
