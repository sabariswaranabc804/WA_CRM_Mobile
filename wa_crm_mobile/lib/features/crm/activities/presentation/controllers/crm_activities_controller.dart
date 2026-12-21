import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/activities/data/crm_activities_repository.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';

class CrmActivitiesState {
  final int tabIndex; // 0: Tasks, 1: Meetings, 2: Calls
  final String taskView;
  final bool upcomingMeetings;
  final List<CrmTaskItem> tasks;
  final CrmTasksSummary? tasksSummary;
  final List<CrmMeetingItem> meetings;
  final List<CrmCallItem> calls;
  final bool isLoading;
  final String? errorMessage;

  const CrmActivitiesState({
    this.tabIndex = 0,
    this.taskView = 'all',
    this.upcomingMeetings = true,
    this.tasks = const [],
    this.tasksSummary,
    this.meetings = const [],
    this.calls = const [],
    this.isLoading = true,
    this.errorMessage,
  });

  CrmActivitiesState copyWith({
    int? tabIndex,
    String? taskView,
    bool? upcomingMeetings,
    List<CrmTaskItem>? tasks,
    CrmTasksSummary? tasksSummary,
    List<CrmMeetingItem>? meetings,
    List<CrmCallItem>? calls,
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CrmActivitiesState(
      tabIndex: tabIndex ?? this.tabIndex,
      taskView: taskView ?? this.taskView,
      upcomingMeetings: upcomingMeetings ?? this.upcomingMeetings,
      tasks: tasks ?? this.tasks,
      tasksSummary: tasksSummary ?? this.tasksSummary,
      meetings: meetings ?? this.meetings,
      calls: calls ?? this.calls,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class CrmActivitiesController extends Notifier<CrmActivitiesState> {
  @override
  CrmActivitiesState build() {
    Future.microtask(() => loadCurrentTab());
    return const CrmActivitiesState(isLoading: true);
  }

  CrmActivitiesRepository get _repo => ref.read(crmActivitiesRepositoryProvider);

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

  Future<void> setUpcomingMeetings(bool upcoming) async {
    if (state.upcomingMeetings == upcoming) return;
    state = state.copyWith(upcomingMeetings: upcoming);
    await loadCurrentTab();
  }

  Future<void> loadCurrentTab() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      if (state.tabIndex == 0) {
        final results = await Future.wait([
          _repo.getTasks(view: state.taskView),
          _repo.getTasksSummary(),
        ]);
        if (!ref.mounted) return;
        state = state.copyWith(
          tasks: results[0] as List<CrmTaskItem>,
          tasksSummary: results[1] as CrmTasksSummary,
          isLoading: false,
          clearError: true,
        );
      } else if (state.tabIndex == 1) {
        final meetings = await _repo.getMeetings(upcoming: state.upcomingMeetings);
        if (!ref.mounted) return;
        state = state.copyWith(
          meetings: meetings,
          isLoading: false,
          clearError: true,
        );
      } else {
        final calls = await _repo.getCalls();
        if (!ref.mounted) return;
        state = state.copyWith(
          calls: calls,
          isLoading: false,
          clearError: true,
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
}

final crmActivitiesControllerProvider =
    NotifierProvider.autoDispose<CrmActivitiesController, CrmActivitiesState>(
  CrmActivitiesController.new,
);
