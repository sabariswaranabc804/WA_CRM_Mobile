import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/data/crm_dashboard_repository.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/controllers/state/crm_dashboard_controller_state.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

export 'package:wa_crm_mobile/features/crm/dashboard/presentation/controllers/state/crm_dashboard_controller_state.dart';

part 'crm_dashboard_controller.g.dart';

@riverpod
class CrmDashboardController extends _$CrmDashboardController {
  CrmDashboardRepository get _repo => ref.read(crmDashboardRepositoryProvider);

  @override
  CrmDashboardControllerState build() {
    Future.microtask(() {
      load();
      loadLookups();
    });
    return CrmDashboardControllerState.initial();
  }

  Future<void> loadLookups() async {
    try {
      final results = await Future.wait([
        ref.read(crmDealsRepositoryProvider).getPipelines(),
        ref.read(crmLeadsRepositoryProvider).getOwners(),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        pipelines: results[0] as List<CrmPipeline>,
        owners: results[1] as List<CrmLeadOwnerOption>,
      );
    } catch (_) {}
  }

  Future<void> setPeriod(CrmPeriod period) async {
    if (state.period == period) return;
    state = state.copyWith(period: period);
    await load();
  }

  Future<void> applyFilters({
    required CrmPeriod period,
    required String? pipelineId,
    required String? ownerId,
  }) async {
    state = state.copyWith(
      period: period,
      pipelineId: (pipelineId == null || pipelineId.isEmpty) ? null : pipelineId,
      ownerId: (ownerId == null || ownerId.isEmpty) ? null : ownerId,
    );
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final data = await _repo.getDashboard(
        period: state.period,
        pipelineId: state.pipelineId,
        ownerId: state.ownerId,
      );
      if (!ref.mounted) return;
      state = state.copyWith(data: data, isLoading: false, errorMessage: null);
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }
}
