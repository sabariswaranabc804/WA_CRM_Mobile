import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/domain/models/crm_dashboard_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

part 'crm_dashboard_controller_state.freezed.dart';

@freezed
abstract class CrmDashboardControllerState with _$CrmDashboardControllerState {
  const CrmDashboardControllerState._();

  const factory CrmDashboardControllerState({
    @Default(CrmPeriod.thisMonth) CrmPeriod period,
    String? pipelineId,
    String? ownerId,
    @Default([]) List<CrmPipeline> pipelines,
    @Default([]) List<CrmLeadOwnerOption> owners,
    CrmDashboardData? data,
    @Default(true) bool isLoading,
    String? errorMessage,
  }) = _CrmDashboardControllerState;

  factory CrmDashboardControllerState.initial() =>
      const CrmDashboardControllerState();

  int get activeFilterCount {
    var count = 0;
    if (period != CrmPeriod.thisMonth) count++;
    if (pipelineId != null && pipelineId!.isNotEmpty) count++;
    if (ownerId != null && ownerId!.isNotEmpty) count++;
    return count;
  }
}
