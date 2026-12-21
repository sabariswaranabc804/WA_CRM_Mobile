import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

part 'crm_leads_controller_state.freezed.dart';

@freezed
abstract class CrmLeadsControllerState with _$CrmLeadsControllerState {
  const CrmLeadsControllerState._();

  const factory CrmLeadsControllerState({
    @Default([]) List<CrmLead> leads,
    CrmLeadsStats? stats,
    @Default([]) List<String> availableSources,
    @Default([]) List<String> unqualifiedReasons,
    @Default('all') String statusFilter,
    String? sourceFilter,
    @Default('created_at') String sortBy,
    @Default('') String searchQuery,
    @Default(1) int page,
    @Default(false) bool hasMore,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmLeadsControllerState;

  factory CrmLeadsControllerState.initial() => const CrmLeadsControllerState();
}
