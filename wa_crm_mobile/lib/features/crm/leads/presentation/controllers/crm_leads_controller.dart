import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_params.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/state/crm_leads_controller_state.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/screens/crm_setup_screen.dart';

export 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/state/crm_leads_controller_state.dart';

part 'crm_leads_controller.g.dart';

@riverpod
class CrmLeadsController extends _$CrmLeadsController {
  static const int pageSize = 20;

  CrmLeadsRepository get _repo => ref.read(crmLeadsRepositoryProvider);

  @override
  CrmLeadsControllerState build() {
    Future.microtask(() {
      loadAll();
      loadLeadSettings();
      loadOwners();
    });
    return CrmLeadsControllerState.initial();
  }

  Future<void> loadLeadSettings() async {
    try {
      final settings = await ref.read(crmSetupRepositoryProvider).getSettings();
      if (!ref.mounted) return;
      state = state.copyWith(
        availableSources: settings.leadSources,
        unqualifiedReasons: settings.unqualifiedReasons,
      );
    } catch (_) {}
  }

  Future<void> loadOwners() async {
    try {
      final owners = await _repo.getOwners();
      if (!ref.mounted) return;
      state = state.copyWith(availableOwners: owners);
    } catch (_) {}
  }

  Future<void> setSourceFilter(String? source) async {
    final normalized = (source == null || source.isEmpty) ? null : source;
    if (state.sourceFilter == normalized) return;
    state = state.copyWith(sourceFilter: normalized);
    await loadAll();
  }

  Future<void> setOwnerFilter(String? ownerId) async {
    final normalized = (ownerId == null || ownerId.isEmpty) ? null : ownerId;
    if (state.ownerFilter == normalized) return;
    state = state.copyWith(ownerFilter: normalized);
    await loadAll();
  }

  Future<void> applyFilters({
    required String? source,
    required String? ownerId,
    required String sort,
  }) async {
    final normSource = (source == null || source.isEmpty) ? null : source;
    final normOwner = (ownerId == null || ownerId.isEmpty) ? null : ownerId;
    state = state.copyWith(
      sourceFilter: normSource,
      ownerFilter: normOwner,
      sortBy: sort,
    );
    await loadAll();
  }

  Future<void> resetAllFilters() async {
    state = state.copyWith(
      statusFilter: 'all',
      sourceFilter: null,
      ownerFilter: null,
      sortBy: 'created_at',
      searchQuery: '',
    );
    await loadAll();
  }

  Future<void> setStatusFilter(String status) async {
    if (state.statusFilter == status) return;
    state = state.copyWith(statusFilter: status);
    await loadAll();
  }

  Future<void> setSortBy(String sort) async {
    if (state.sortBy == sort) return;
    state = state.copyWith(sortBy: sort);
    await loadAll();
  }

  Future<void> setSearchQuery(String query) async {
    state = state.copyWith(searchQuery: query);
    await loadAll();
  }

  Future<void> loadAll() async {
    state = state.copyWith(isLoading: true, page: 1, errorMessage: null);
    try {
      final results = await Future.wait([
        _repo.getLeads(
          page: 1,
          limit: pageSize,
          sort: state.sortBy,
          status: state.statusFilter,
          source: state.sourceFilter,
          ownerId: state.ownerFilter,
          search: state.searchQuery,
        ),
        _repo.getStats(),
      ]);
      if (!ref.mounted) return;
      final page = results[0] as CrmLeadsPage;
      final stats = results[1] as CrmLeadsStats;
      state = state.copyWith(
        leads: page.items,
        stats: stats,
        page: 1,
        hasMore: page.hasMore,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    final nextPage = state.page + 1;
    state = state.copyWith(isLoadingMore: true);
    try {
      final result = await _repo.getLeads(
        page: nextPage,
        limit: pageSize,
        sort: state.sortBy,
        status: state.statusFilter,
        source: state.sourceFilter,
        ownerId: state.ownerFilter,
        search: state.searchQuery,
      );
      if (!ref.mounted) return;
      state = state.copyWith(
        leads: [...state.leads, ...result.items],
        page: nextPage,
        hasMore: result.hasMore,
        isLoadingMore: false,
      );
    } catch (_) {
      if (!ref.mounted) return;
      state = state.copyWith(isLoadingMore: false);
    }
  }

  Future<CrmLead?> fetchLeadDetail(String id) async {
    try {
      return await _repo.getLeadById(id);
    } catch (_) {
      return null;
    }
  }

  Future<List<CrmPipeline>> fetchPipelines() {
    return ref.read(crmDealsRepositoryProvider).getPipelines();
  }

  Future<List<CrmDocumentItem>> fetchLeadDocuments(String leadId) async {
    try {
      return await ref.read(crmDocumentsRepositoryProvider).getDocuments(
            relatedType: 'lead',
            relatedId: leadId,
            limit: 50,
          );
    } catch (_) {
      return const [];
    }
  }

  Future<CrmLeadMutationResult> createLead(CreateCrmLeadParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      final res = await _repo.createLead(params);
      await loadAll();
      return res;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<CrmLead> updateLead(String id, UpdateCrmLeadParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      final updated = await _repo.updateLead(id, params);
      await loadAll();
      return updated;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteLead(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteLead(id);
      await loadAll();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<String?> convertLead(String id, ConvertCrmLeadParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      final dealId = await _repo.convertLead(id, params);
      await loadAll();
      return dealId;
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
