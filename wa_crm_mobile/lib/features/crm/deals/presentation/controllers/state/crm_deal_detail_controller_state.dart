import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

part 'crm_deal_detail_controller_state.freezed.dart';

@freezed
abstract class CrmDealDetailControllerState
    with _$CrmDealDetailControllerState {
  const CrmDealDetailControllerState._();

  const factory CrmDealDetailControllerState({
    CrmDeal? deal,
    CrmPipeline? pipeline,
    @Default([]) List<CrmLeadOwnerOption> owners,
    @Default([]) List<CrmDealActivity> activities,
    @Default([]) List<CrmDealTask> tasks,
    @Default([]) List<CrmMeetingItem> meetings,
    @Default([]) List<CrmDocumentItem> documents,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmDealDetailControllerState;

  factory CrmDealDetailControllerState.initial() =>
      const CrmDealDetailControllerState();
}
