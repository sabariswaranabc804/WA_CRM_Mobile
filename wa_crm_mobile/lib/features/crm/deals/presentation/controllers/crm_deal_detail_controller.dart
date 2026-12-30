import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/activities/data/crm_activities_repository.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_params.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_params.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/state/crm_deal_detail_controller_state.dart';
import 'package:wa_crm_mobile/features/crm/documents/data/crm_documents_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

export 'package:wa_crm_mobile/features/crm/deals/presentation/controllers/state/crm_deal_detail_controller_state.dart';

part 'crm_deal_detail_controller.g.dart';

@riverpod
class CrmDealDetailController extends _$CrmDealDetailController {
  CrmDealsRepository get _repo => ref.read(crmDealsRepositoryProvider);
  CrmActivitiesRepository get _actRepo =>
      ref.read(crmActivitiesRepositoryProvider);

  @override
  CrmDealDetailControllerState build(String dealId) {
    Future.microtask(() => load());
    return CrmDealDetailControllerState.initial();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final docsRepo = ref.read(crmDocumentsRepositoryProvider);
      final ownersRepo = ref.read(crmLeadsRepositoryProvider);
      final results = await Future.wait([
        _repo.getDealById(dealId),
        _repo.getDealActivities(dealId).catchError((_) => <CrmDealActivity>[]),
        _repo.getDealTasks(dealId).catchError((_) => <CrmDealTask>[]),
        docsRepo
            .getDocuments(relatedType: 'deal', relatedId: dealId, limit: 50)
            .catchError((_) => <CrmDocumentItem>[]),
        _repo.getPipelines().catchError((_) => <CrmPipeline>[]),
        ownersRepo.getOwners().catchError((_) => <CrmLeadOwnerOption>[]),
        _actRepo
            .getMeetingsForDeal(dealId)
            .catchError((_) => <CrmMeetingItem>[]),
      ]);
      if (!ref.mounted) return;
      final deal = results[0] as CrmDeal;
      final pipelines = results[4] as List<CrmPipeline>;
      CrmPipeline? matchedPipeline;
      if (deal.pipelineId != null && pipelines.isNotEmpty) {
        final hits = pipelines.where((p) => p.id == deal.pipelineId);
        if (hits.isNotEmpty) matchedPipeline = hits.first;
      }

      state = state.copyWith(
        deal: deal,
        pipeline: matchedPipeline,
        activities: results[1] as List<CrmDealActivity>,
        tasks: results[2] as List<CrmDealTask>,
        documents: results[3] as List<CrmDocumentItem>,
        owners: results[5] as List<CrmLeadOwnerOption>,
        meetings: results[6] as List<CrmMeetingItem>,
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

  Future<void> updateDeal(UpdateCrmDealParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.updateDeal(dealId, params);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> moveStage(String stageId) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.moveStage(dealId, stageId);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> assignOwner(String? ownerId) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.assignOwner(dealId, ownerId);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> markWon() async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.closeDeal(dealId, status: 'won');
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> markLost({String? reason}) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.closeDeal(dealId, status: 'lost', lostReason: reason);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> deleteDeal() async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.deleteDeal(dealId);
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> logActivity(CreateDealActivityParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.createActivity(dealId, params);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> addTask(CreateDealTaskParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.createTask(dealId, params);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> bookMeeting(BookMeetingParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _actRepo.bookMeeting(params);
      await load();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
