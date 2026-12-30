import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/activities/data/crm_activities_repository.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_params.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/controllers/state/crm_activities_controller_state.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';

export 'package:wa_crm_mobile/features/crm/activities/presentation/controllers/state/crm_activities_controller_state.dart';

part 'crm_activities_controller.g.dart';

@riverpod
class CrmActivitiesController extends _$CrmActivitiesController {
  CrmActivitiesRepository get _repo =>
      ref.read(crmActivitiesRepositoryProvider);

  @override
  CrmActivitiesControllerState build() {
    Future.microtask(() {
      loadCurrentTab();
      loadLookups();
    });
    return CrmActivitiesControllerState.initial();
  }

  Future<void> loadLookups() async {
    try {
      final results = await Future.wait([
        ref.read(crmLeadsRepositoryProvider).getOwners(),
        ref
            .read(crmDealsRepositoryProvider)
            .getDeals(pipelineId: '', status: 'open', limit: 100)
            .catchError((_) => <CrmDeal>[]),
      ]);
      if (!ref.mounted) return;
      state = state.copyWith(
        owners: results[0] as List<CrmLeadOwnerOption>,
        openDeals: results[1] as List<CrmDeal>,
      );
    } catch (_) {}
  }

  Future<void> setTab(int index) async {
    if (state.tabIndex == index) return;
    state = state.copyWith(tabIndex: index);
    await loadCurrentTab();
  }

  Future<void> setTaskView(String view) async {
    if (state.taskView == view) return;
    state = state.copyWith(taskView: view);
    await loadCurrentTab();
  }

  Future<void> setTaskTypeFilter(String? type) async {
    final norm = (type == null || type.isEmpty) ? null : type;
    if (state.taskTypeFilter == norm) return;
    state = state.copyWith(taskTypeFilter: norm);
    await loadCurrentTab();
  }

  Future<void> setTaskSearch(String query) async {
    state = state.copyWith(taskSearch: query);
    await loadCurrentTab();
  }

  Future<void> applyTaskFilters({
    required String? type,
    required String? ownerId,
  }) async {
    state = state.copyWith(
      taskTypeFilter: (type == null || type.isEmpty) ? null : type,
      taskOwnerFilter: (ownerId == null || ownerId.isEmpty) ? null : ownerId,
    );
    await loadCurrentTab();
  }

  Future<void> applyCallFilters({
    required String kind,
    required String? direction,
  }) async {
    state = state.copyWith(
      callKindFilter: kind.isEmpty ? 'all' : kind,
      callDirectionFilter:
          (direction == null || direction.isEmpty) ? null : direction,
    );
    await loadCurrentTab();
  }

  Future<void> setUpcomingMeetings(bool upcoming) async {
    if (state.upcomingMeetings == upcoming) return;
    state = state.copyWith(upcomingMeetings: upcoming);
    await loadCurrentTab();
  }

  Future<void> setCallKindFilter(String kind) async {
    if (state.callKindFilter == kind) return;
    state = state.copyWith(callKindFilter: kind);
    await loadCurrentTab();
  }

  Future<void> setCallDirectionFilter(String? dir) async {
    final norm = (dir == null || dir.isEmpty) ? null : dir;
    if (state.callDirectionFilter == norm) return;
    state = state.copyWith(callDirectionFilter: norm);
    await loadCurrentTab();
  }

  Future<void> setCallSearch(String query) async {
    state = state.copyWith(callSearch: query);
    await loadCurrentTab();
  }

  Future<void> loadCurrentTab() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      if (state.tabIndex == 0) {
        final results = await Future.wait([
          _repo.getTasks(
            view: state.taskView,
            type: state.taskTypeFilter,
            assignedTo: state.taskOwnerFilter,
            search: state.taskSearch,
          ),
          _repo.getTasksSummary(),
        ]);
        if (!ref.mounted) return;
        state = state.copyWith(
          tasks: results[0] as List<CrmTaskItem>,
          tasksSummary: results[1] as CrmTasksSummary,
          isLoading: false,
          errorMessage: null,
        );
      } else if (state.tabIndex == 1) {
        final meetings =
            await _repo.getMeetings(upcoming: state.upcomingMeetings);
        if (!ref.mounted) return;
        state = state.copyWith(
          meetings: meetings,
          isLoading: false,
          errorMessage: null,
        );
      } else {
        final calls = await _repo.getCalls(
          kind: state.callKindFilter,
          direction: state.callDirectionFilter,
          search: state.callSearch,
        );
        if (!ref.mounted) return;
        state = state.copyWith(
          calls: calls,
          isLoading: false,
          errorMessage: null,
        );
      }
    } catch (e) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: apiErrorMessage(e),
      );
    }
  }

  Future<void> createTask(SaveCrmTaskParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.createTask(params);
      await loadCurrentTab();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> updateTask(String id, SaveCrmTaskParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.updateTask(id, params);
      await loadCurrentTab();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> toggleTaskCompleted(CrmTaskItem task) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.setTaskCompleted(task.id, !task.isCompleted);
      await loadCurrentTab();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> bookMeeting(BookMeetingParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.bookMeeting(params);
      await loadCurrentTab();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> cancelMeeting(String id) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.cancelMeeting(id);
      await loadCurrentTab();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }

  Future<void> logCall(LogCallParams params) async {
    state = state.copyWith(isMutating: true);
    try {
      await _repo.logCall(params);
      await loadCurrentTab();
    } finally {
      if (ref.mounted) state = state.copyWith(isMutating: false);
    }
  }
}
