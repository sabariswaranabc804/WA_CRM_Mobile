import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

part 'crm_activities_controller_state.freezed.dart';

@freezed
abstract class CrmActivitiesControllerState
    with _$CrmActivitiesControllerState {
  const CrmActivitiesControllerState._();

  const factory CrmActivitiesControllerState({
    @Default(0) int tabIndex, // 0: Tasks, 1: Meetings, 2: Calls
    @Default('all') String taskView,
    String? taskTypeFilter,
    String? taskOwnerFilter,
    @Default('') String taskSearch,
    @Default(true) bool upcomingMeetings,
    @Default('all') String callKindFilter,
    String? callDirectionFilter,
    @Default('') String callSearch,
    @Default([]) List<CrmTaskItem> tasks,
    CrmTasksSummary? tasksSummary,
    @Default([]) List<CrmMeetingItem> meetings,
    @Default([]) List<CrmCallItem> calls,
    @Default([]) List<CrmLeadOwnerOption> owners,
    @Default([]) List<CrmDeal> openDeals,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmActivitiesControllerState;

  factory CrmActivitiesControllerState.initial() =>
      const CrmActivitiesControllerState();
}
