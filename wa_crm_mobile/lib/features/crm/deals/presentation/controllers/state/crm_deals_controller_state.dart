import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

part 'crm_deals_controller_state.freezed.dart';

@freezed
abstract class CrmDealsControllerState with _$CrmDealsControllerState {
  const CrmDealsControllerState._();

  const factory CrmDealsControllerState({
    @Default([]) List<CrmPipeline> pipelines,
    String? selectedPipelineId,
    @Default([]) List<CrmBoardColumn> columns,
    @Default([]) List<CrmDeal> listDeals,
    @Default([]) List<CrmLeadOwnerOption> owners,
    @Default([]) List<String> lostReasons,
    CrmDealStats? stats,
    @Default(true) bool isBoardView,
    @Default('open') String statusFilter,
    String? ownerFilter,
    String? sourceFilter,
    String? priorityFilter,
    @Default('') String searchQuery,
    @Default(true) bool isLoading,
    @Default(false) bool isMutating,
    String? errorMessage,
  }) = _CrmDealsControllerState;

  factory CrmDealsControllerState.initial() => const CrmDealsControllerState();

  int get activeFilterCount {
    var count = 0;
    if (statusFilter != 'open') count++;
    if (ownerFilter != null && ownerFilter!.isNotEmpty) count++;
    if (sourceFilter != null && sourceFilter!.isNotEmpty) count++;
    if (priorityFilter != null && priorityFilter!.isNotEmpty) count++;
    return count;
  }

  bool get hasAnyFilter => activeFilterCount > 0 || searchQuery.trim().isNotEmpty;

  bool matchesFilters(CrmDeal d) {
    if (ownerFilter != null && ownerFilter!.isNotEmpty) {
      if (ownerFilter == 'unassigned' &&
          d.ownerId != null &&
          d.ownerId!.isNotEmpty) {
        return false;
      } else if (ownerFilter != 'unassigned' &&
          ownerFilter != 'me' &&
          d.ownerId != ownerFilter) {
        return false;
      }
    }
    if (sourceFilter != null &&
        sourceFilter!.isNotEmpty &&
        d.source != sourceFilter) {
      return false;
    }
    if (priorityFilter != null &&
        priorityFilter!.isNotEmpty &&
        d.priority != priorityFilter) {
      return false;
    }
    final q = searchQuery.trim().toLowerCase();
    if (q.isNotEmpty) {
      final hit = d.displayTitle.toLowerCase().contains(q) ||
          (d.contactName ?? '').toLowerCase().contains(q) ||
          (d.contactPhone ?? '').toLowerCase().contains(q);
      if (!hit) return false;
    }
    return true;
  }

  List<CrmDeal> get filteredListDeals =>
      listDeals.where(matchesFilters).toList();
}
