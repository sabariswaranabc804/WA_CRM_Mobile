import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/controllers/crm_activities_controller.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/widgets/crm_activities_tabs.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/widgets/crm_activity_filter_sheets.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/widgets/crm_activity_modals.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmActivitiesScreen extends ConsumerStatefulWidget {
  const CrmActivitiesScreen({super.key});

  @override
  ConsumerState<CrmActivitiesScreen> createState() =>
      _CrmActivitiesScreenState();
}

class _CrmActivitiesScreenState extends ConsumerState<CrmActivitiesScreen> {
  final _taskSearchCtrl = TextEditingController();
  final _callSearchCtrl = TextEditingController();
  final _debouncer = Debouncer(kSearchDebounce);

  @override
  void dispose() {
    _taskSearchCtrl.dispose();
    _callSearchCtrl.dispose();
    _debouncer.dispose();
    super.dispose();
  }

  Future<void> _openTaskSheet({CrmTaskItem? task}) async {
    final state = ref.read(crmActivitiesControllerProvider);
    final ctrl = ref.read(crmActivitiesControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => ScheduleTaskSheet(
        task: task,
        deals: state.openDeals,
        owners: state.owners,
        onSubmit: (params) => task == null
            ? ctrl.createTask(params)
            : ctrl.updateTask(task.id, params),
      ),
    );
  }

  Future<void> _openBookMeeting() async {
    final ctrl = ref.read(crmActivitiesControllerProvider.notifier);
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => BookMeetingSheet(onSubmit: ctrl.bookMeeting),
    );
  }

  Future<void> _openLogCall() async {
    final state = ref.read(crmActivitiesControllerProvider);
    final ctrl = ref.read(crmActivitiesControllerProvider.notifier);
    if (state.openDeals.isEmpty) {
      showAppSnack(context, 'Create a deal first to log a call.');
      return;
    }
    await showAppBottomSheet<bool>(
      context,
      builder: (_) => LogCallSheet(
        deals: state.openDeals,
        onSubmit: ctrl.logCall,
      ),
    );
  }

  Future<void> _cancelMeeting(CrmMeetingItem meeting) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Cancel meeting?',
      message: 'Cancel "${meeting.title}"?',
      confirmLabel: 'Cancel meeting',
      destructive: true,
      icon: Icons.cancel_outlined,
    );
    if (!ok || !mounted) return;
    try {
      await ref
          .read(crmActivitiesControllerProvider.notifier)
          .cancelMeeting(meeting.id);
      if (mounted) showAppSnack(context, 'Meeting cancelled');
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _toggleTaskDone(CrmTaskItem task) async {
    try {
      await ref
          .read(crmActivitiesControllerProvider.notifier)
          .toggleTaskCompleted(task);
      if (mounted) {
        showAppSnack(
          context,
          task.isCompleted ? 'Task reopened' : 'Task completed',
        );
      }
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _openTaskFilters() async {
    final state = ref.read(crmActivitiesControllerProvider);
    final ctrl = ref.read(crmActivitiesControllerProvider.notifier);
    final picked = await showAppBottomSheet<TasksFilterSelection>(
      context,
      builder: (_) => CrmTasksFilterSheet(
        initialType: state.taskTypeFilter,
        initialOwnerId: state.taskOwnerFilter,
        owners: state.owners,
      ),
    );
    if (picked != null && mounted) {
      await ctrl.applyTaskFilters(type: picked.type, ownerId: picked.ownerId);
    }
  }

  Future<void> _openCallFilters() async {
    final state = ref.read(crmActivitiesControllerProvider);
    final ctrl = ref.read(crmActivitiesControllerProvider.notifier);
    final picked = await showAppBottomSheet<CallsFilterSelection>(
      context,
      builder: (_) => CrmCallsFilterSheet(
        initialKind: state.callKindFilter,
        initialDirection: state.callDirectionFilter,
      ),
    );
    if (picked != null && mounted) {
      await ctrl.applyCallFilters(
        kind: picked.kind,
        direction: picked.direction,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!canAny(
      ref,
      const ['appointment.view', 'call.view', 'lead.view', 'crm.view'],
    )) {
      return Scaffold(
        appBar: AppBar(title: const Text('Activities')),
        body: const NoAccessView(moduleName: 'Activities'),
      );
    }

    final state = ref.watch(crmActivitiesControllerProvider);
    final ctrl = ref.read(crmActivitiesControllerProvider.notifier);
    final canManageTasks = can(ref, 'lead.edit');
    final canBookMeeting = can(ref, 'appointment.create');
    final canCancelMeeting = can(ref, 'appointment.cancel');
    final canLogCall = canAny(ref, const ['call.place', 'lead.edit']);

    Widget? fab;
    if (state.tabIndex == 0 && canManageTasks) {
      fab = FloatingActionButton.extended(
        onPressed: () => _openTaskSheet(),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Schedule task'),
      );
    } else if (state.tabIndex == 1 && canBookMeeting) {
      fab = FloatingActionButton.extended(
        onPressed: _openBookMeeting,
        icon: const Icon(Icons.event_outlined),
        label: const Text('Book meeting'),
      );
    } else if (state.tabIndex == 2 && canLogCall) {
      fab = FloatingActionButton.extended(
        onPressed: _openLogCall,
        icon: const Icon(Icons.add_call),
        label: const Text('Log call'),
      );
    }

    final taskFilterCount = (state.taskTypeFilter != null ? 1 : 0) +
        (state.taskOwnerFilter != null ? 1 : 0);
    final callFilterCount = (state.callKindFilter != 'all' ? 1 : 0) +
        (state.callDirectionFilter != null ? 1 : 0);
    final activeFilterCount =
        state.tabIndex == 0 ? taskFilterCount : callFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activities'),
        actions: [
          if (state.tabIndex == 0 || state.tabIndex == 2)
            IconButton(
              tooltip: state.tabIndex == 0 ? 'Filter tasks' : 'Filter calls',
              onPressed: state.tabIndex == 0
                  ? _openTaskFilters
                  : _openCallFilters,
              icon: Badge(
                isLabelVisible: activeFilterCount > 0,
                label: Text('$activeFilterCount'),
                child: Icon(
                  Icons.tune_rounded,
                  color: activeFilterCount > 0
                      ? AppColors.accent(context)
                      : null,
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: fab,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: SegmentedButton<int>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: 0, label: Text('Tasks')),
                ButtonSegment(value: 1, label: Text('Meetings')),
                ButtonSegment(value: 2, label: Text('Calls')),
              ],
              selected: {state.tabIndex},
              onSelectionChanged: (s) => ctrl.setTab(s.first),
            ),
          ),
          Expanded(
            child: state.isLoading
                ? const AppLoader()
                : state.errorMessage != null
                    ? AppErrorState(
                        message: state.errorMessage!,
                        onRetry: ctrl.loadCurrentTab,
                      )
                    : state.tabIndex == 0
                        ? CrmTasksTab(
                            state: state,
                            searchController: _taskSearchCtrl,
                            canManage: canManageTasks,
                            onSearchChanged: (v) =>
                                _debouncer.run(() => ctrl.setTaskSearch(v)),
                            onViewChanged: ctrl.setTaskView,
                            onToggleDone: _toggleTaskDone,
                            onEdit: (t) => _openTaskSheet(task: t),
                            onSchedule: () => _openTaskSheet(),
                            onRefresh: ctrl.loadCurrentTab,
                          )
                        : state.tabIndex == 1
                            ? CrmMeetingsTab(
                                state: state,
                                canBook: canBookMeeting,
                                canCancel: canCancelMeeting,
                                onRangeChanged: ctrl.setUpcomingMeetings,
                                onBook: _openBookMeeting,
                                onCancel: _cancelMeeting,
                                onRefresh: ctrl.loadCurrentTab,
                              )
                            : CrmCallsTab(
                                state: state,
                                searchController: _callSearchCtrl,
                                onSearchChanged: (v) => _debouncer
                                    .run(() => ctrl.setCallSearch(v)),
                                onKindChanged: ctrl.setCallKindFilter,
                                onDirectionChanged: ctrl.setCallDirectionFilter,
                                onRefresh: ctrl.loadCurrentTab,
                              ),
          ),
        ],
      ),
    );
  }
}
