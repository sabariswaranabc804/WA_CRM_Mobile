import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/controllers/crm_activities_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmActivitiesScreen extends ConsumerWidget {
  const CrmActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmActivitiesControllerProvider);
    final controller = ref.read(crmActivitiesControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Activities')),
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
              onSelectionChanged: (s) => controller.setTab(s.first),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: controller.loadCurrentTab,
              child: _buildTabBody(context, state, controller),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBody(
    BuildContext context,
    CrmActivitiesState state,
    CrmActivitiesController controller,
  ) {
    if (state.isLoading) {
      return const AppLoader();
    }
    if (state.errorMessage != null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.loadCurrentTab,
      );
    }

    if (state.tabIndex == 0) {
      final sum = state.tasksSummary;
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          if (sum != null)
            Row(
              children: [
                Expanded(
                  child: CrmKpiCard(
                    label: 'Due today',
                    value: '${sum.dueToday}',
                    icon: Icons.today_rounded,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: CrmKpiCard(
                    label: 'Overdue',
                    value: '${sum.overdue}',
                    icon: Icons.warning_amber_rounded,
                    color: AppColors.danger,
                  ),
                ),
              ],
            ),
          const SizedBox(height: AppSpacing.md),
          if (state.tasks.isEmpty)
            const AppEmptyState(
              icon: Icons.task_alt_rounded,
              title: 'No tasks',
            )
          else
            ...state.tasks.map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: AppCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              t.title,
                              style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          AppBadge.status(t.status),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        [
                          if (t.taskType != null) t.taskType!,
                          if (t.leadTitle != null) t.leadTitle!,
                          if (t.ownerName != null) t.ownerName!,
                        ].join(' • '),
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.subtitle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    }

    if (state.tabIndex == 1) {
      if (state.meetings.isEmpty) {
        return const AppEmptyState(
          icon: Icons.event_outlined,
          title: 'No meetings found',
        );
      }
      return ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: state.meetings.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (ctx, i) {
          final m = state.meetings[i];
          return AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        m.title,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    AppBadge.status(m.status),
                  ],
                ),
                if (m.contactName != null || m.startsAt != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    [
                      if (m.contactName != null) m.contactName!,
                      if (m.startsAt != null) m.startsAt!,
                    ].join(' • '),
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.subtitle(ctx),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      );
    }

    if (state.calls.isEmpty) {
      return const AppEmptyState(
        icon: Icons.call_outlined,
        title: 'No calls found',
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: state.calls.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (ctx, i) {
        final c = state.calls[i];
        return AppCard(
          margin: EdgeInsets.zero,
          child: Row(
            children: [
              Icon(
                c.direction.toLowerCase() == 'inbound'
                    ? Icons.call_received_rounded
                    : Icons.call_made_rounded,
                color: AppColors.accent(ctx),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.contactName ?? c.contactPhone ?? 'Call',
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      [
                        c.direction.toUpperCase(),
                        '${c.durationSeconds}s',
                        if (c.userName != null) c.userName!,
                      ].join(' • '),
                      style: TextStyle(
                        fontSize: 12.5,
                        color: AppColors.subtitle(ctx),
                      ),
                    ),
                  ],
                ),
              ),
              AppBadge.status(c.status),
            ],
          ),
        );
      },
    );
  }
}
