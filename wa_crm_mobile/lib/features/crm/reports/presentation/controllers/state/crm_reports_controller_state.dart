import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/reports/domain/models/crm_report_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';

part 'crm_reports_controller_state.freezed.dart';

@freezed
abstract class CrmReportsControllerState with _$CrmReportsControllerState {
  const CrmReportsControllerState._();

  const factory CrmReportsControllerState({
    @Default(CrmPeriod.thisMonth) CrmPeriod period,
    String? pipelineId,
    String? ownerId,
    @Default([]) List<CrmPipeline> pipelines,
    @Default([]) List<CrmLeadOwnerOption> owners,
    CrmReportData? data,
    @Default(true) bool isLoading,
    String? exportingSection,
    String? errorMessage,
  }) = _CrmReportsControllerState;

  factory CrmReportsControllerState.initial() =>
      const CrmReportsControllerState();

  int get activeFilterCount {
    var count = 0;
    if (period != CrmPeriod.thisMonth) count++;
    if (pipelineId != null && pipelineId!.isNotEmpty) count++;
    if (ownerId != null && ownerId!.isNotEmpty) count++;
    return count;
  }
}
