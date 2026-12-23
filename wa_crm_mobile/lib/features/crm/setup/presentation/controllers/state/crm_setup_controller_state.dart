import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';

part 'crm_setup_controller_state.freezed.dart';

@freezed
abstract class CrmSetupControllerState with _$CrmSetupControllerState {
  const CrmSetupControllerState._();

  const factory CrmSetupControllerState({
    CrmSettingsData? settings,
    @Default([]) List<CrmAssignmentRule> rules,
    @Default([]) List<CrmTeamItem> teams,
    @Default([]) List<CrmLeadOwnerOption> owners,
    @Default([]) List<CrmPipeline> pipelines,
    @Default('lead') String chatbotRouting,
    @Default('lead') String adsRouting,
    @Default(false) bool routingDirty,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmSetupControllerState;

  factory CrmSetupControllerState.initial() => const CrmSetupControllerState();
}
