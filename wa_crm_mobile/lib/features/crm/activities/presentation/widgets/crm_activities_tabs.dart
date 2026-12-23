import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/controllers/crm_activities_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

String _fmtDate(String? raw) {
  if (raw == null || raw.isEmpty) return '';
  final dt = DateTime.tryParse(raw)?.toLocal();
  return dt == null ? raw : fullDateTime(dt);
}

class CrmTasksTab extends StatelessWidget {
  final CrmActivitiesControllerState state;
  final TextEditingController searchController;
  final bool canManage;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onViewChanged;
  final ValueChanged<CrmTaskItem> onToggleDone;
  final ValueChanged<CrmTaskItem> onEdit;
  final VoidCallback onSchedule;
  final Future<void> Function() onRefresh;

  const CrmTasksTab({
    super.key,
    required this.state,
    required this.searchController,
    required this.canManage,
    required this.onSearchChanged,
    required this.onViewChanged,
    required this.onToggleDone,
    required this.onEdit,
    required this.onSchedule,
    required this.onRefresh,
  });

  static const _views = <(String, String)>[
    ('all', 'All'),
    ('today', 'Today'),
    ('upcoming', 'Upcoming'),
    ('overdue', 'Overdue'),
    ('completed', 'Completed'),
  ];

  @override
  Widget build(BuildContext context) {
    final sum = state.tasksSummary;
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          96,
        ),
        children: [
          if (sum != null)
            SizedBox(
              height: 112,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Total',
                      value: '${sum.total}',
                      icon: Icons.task_alt_rounded,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Due today',
                      value: '${sum.dueToday}',
                      icon: Icons.today_rounded,
                      color: AppColors.info,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Upcoming',
                      value: '${sum.upcoming}',
                      icon: Icons.upcoming_outlined,
                      color: AppColors.warning,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Overdue',
                      value: '${sum.overdue}',
                      icon: Icons.warning_amber_rounded,
                      color: AppColors.danger,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  SizedBox(
                    width: 120,
                    child: CrmKpiCard(
                      label: 'Completed',
                      value: '${sum.completed}',
                      icon: Icons.check_circle_outline_rounded,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.md),
          AppInput(
            controller: searchController,
            hint: 'Search title, deal or contact…',
            prefixIcon: Icons.search_rounded,
            onChanged: onSearchChanged,
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _views.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (_, i) {
                final (key, label) = _views[i];
                return ChoiceChip(
                  label: Text(label),
                  selected: state.taskView == key,
                  onSelected: (_) => onViewChanged(key),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          if (state.tasks.isEmpty)
            AppEmptyState(
              icon: Icons.task_alt_rounded,
              title: 'No tasks here yet.',
              message: 'Schedule one to get started.',
              action: canManage
                  ? FilledButton.icon(
                      onPressed: onSchedule,
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: const Text('Schedule task'),
                    )
                  : null,
            )
          else
            ...state.tasks.map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: AppCard(
                  margin: EdgeInsets.zero,
                  onTap: canManage ? () => onEdit(t) : null,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: t.isCompleted,
                        onChanged: canManage ? (_) => onToggleDone(t) : null,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    t.title,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                      decoration: t.isCompleted
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                ),
                                AppBadge.status(t.priority),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              [
                                if (t.taskType != null) t.taskType!,
                                if (t.leadTitle != null) t.leadTitle!,
                                if (t.ownerName != null) t.ownerName!,
                                if (t.dueAt != null) _fmtDate(t.dueAt),
                              ].join(' • '),
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.subtitle(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CrmMeetingsTab extends StatelessWidget {
  final CrmActivitiesControllerState state;
  final bool canBook;
  final bool canCancel;
  final ValueChanged<bool> onRangeChanged;
  final VoidCallback onBook;
  final ValueChanged<CrmMeetingItem> onCancel;
  final Future<void> Function() onRefresh;

  const CrmMeetingsTab({
    super.key,
    required this.state,
    required this.canBook,
    required this.canCancel,
    required this.onRangeChanged,
    required this.onBook,
    required this.onCancel,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xs,
          ),
          child: Row(
            children: [
              ChoiceChip(
                label: const Text('Upcoming (60d)'),
                selected: state.upcomingMeetings,
                onSelected: (_) => onRangeChanged(true),
              ),
              const SizedBox(width: AppSpacing.sm),
              ChoiceChip(
                label: const Text('Past (60d)'),
                selected: !state.upcomingMeetings,
                onSelected: (_) => onRangeChanged(false),
              ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: state.meetings.isEmpty
                ? ListView(
                    children: [
                      AppEmptyState(
                        icon: Icons.event_outlined,
                        title: state.upcomingMeetings
                            ? 'No meetings booked for the next 60 days.'
                            : 'No past meetings in the last 60 days.',
                        action: canBook
                            ? FilledButton.icon(
                                onPressed: onBook,
                                icon: const Icon(Icons.add_rounded, size: 18),
                                label: const Text('Book meeting'),
                              )
                            : null,
                      ),
                    ],
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      96,
                    ),
                    itemCount: state.meetings.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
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
                                if (canCancel)
                                  IconButton(
                                    tooltip: 'Cancel meeting',
                                    visualDensity: VisualDensity.compact,
                                    icon: const Icon(
                                      Icons.cancel_outlined,
                                      color: AppColors.danger,
                                      size: 20,
                                    ),
                                    onPressed: () => onCancel(m),
                                  ),
                              ],
                            ),
                            Text(
                              [
                                if (m.contactName != null) m.contactName!,
                                if (m.startsAt != null) _fmtDate(m.startsAt),
                                '${m.durationMinutes} min',
                              ].join(' • '),
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.subtitle(ctx),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class CrmCallsTab extends StatelessWidget {
  final CrmActivitiesControllerState state;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onKindChanged;
  final ValueChanged<String?> onDirectionChanged;
  final Future<void> Function() onRefresh;

  const CrmCallsTab({
    super.key,
    required this.state,
    required this.searchController,
    required this.onSearchChanged,
    required this.onKindChanged,
    required this.onDirectionChanged,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xs,
          ),
          child: AppInput(
            controller: searchController,
            hint: 'Search contact, number or deal…',
            prefixIcon: Icons.search_rounded,
            onChanged: onSearchChanged,
          ),
        ),
        SizedBox(
          height: 40,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            scrollDirection: Axis.horizontal,
            children: [
              for (final k in const [
                ('all', 'All calls'),
                ('whatsapp', 'WhatsApp calls'),
                ('logged', 'Logged calls'),
              ])
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: ChoiceChip(
                    label: Text(k.$2),
                    selected: state.callKindFilter == k.$1,
                    onSelected: (_) => onKindChanged(k.$1),
                  ),
                ),
              for (final d in const [
                ('inbound', 'Inbound'),
                ('outbound', 'Outbound'),
              ])
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.sm),
                  child: ChoiceChip(
                    label: Text(d.$2),
                    selected: state.callDirectionFilter == d.$1,
                    onSelected: (sel) => onDirectionChanged(sel ? d.$1 : null),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: state.calls.isEmpty
                ? const AppEmptyState(
                    icon: Icons.call_outlined,
                    title: 'No calls found',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      96,
                    ),
                    itemCount: state.calls.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (ctx, i) {
                      final c = state.calls[i];
                      final isIn = c.direction.toLowerCase() == 'inbound';
                      return AppCard(
                        margin: EdgeInsets.zero,
                        child: Row(
                          children: [
                            Icon(
                              isIn
                                  ? Icons.call_received_rounded
                                  : Icons.call_made_rounded,
                              color: c.status.toLowerCase() == 'missed'
                                  ? AppColors.danger
                                  : AppColors.accent(ctx),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    c.contactName ?? c.contactPhone ?? 'Call',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    [
                                      isIn ? 'Inbound' : 'Outbound',
                                      if (c.durationSeconds != null)
                                        '${c.durationSeconds}s',
                                      c.leadTitle ?? 'No deal',
                                      if (c.userName != null) c.userName!,
                                      if (c.occurredAt != null)
                                        _fmtDate(c.occurredAt),
                                    ].join(' • '),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.subtitle(ctx),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            AppBadge.status(c.status),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
