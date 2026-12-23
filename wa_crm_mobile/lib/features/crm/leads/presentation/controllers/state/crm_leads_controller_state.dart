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
    @Default([]) List<CrmLeadOwnerOption> availableOwners,
    @Default('all') String statusFilter,
    String? sourceFilter,
    String? ownerFilter,
    @Default('created_at') String sortBy,
    @Default('') String searchQuery,
    @Default(1) int page,
    @Default(false) bool hasMore,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmLeadsControllerState;

  int get activeFilterCount {
    var count = 0;
    if (sourceFilter != null && sourceFilter!.isNotEmpty) count++;
    if (ownerFilter != null && ownerFilter!.isNotEmpty) count++;
    if (sortBy != 'created_at') count++;
    return count;
  }

  bool get hasAnyFilter =>
      statusFilter != 'all' ||
      (sourceFilter != null && sourceFilter!.isNotEmpty) ||
      (ownerFilter != null && ownerFilter!.isNotEmpty) ||
      searchQuery.trim().isNotEmpty;

  factory CrmLeadsControllerState.initial() => const CrmLeadsControllerState();
}
