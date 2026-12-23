import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/widgets/crm_dashboard_filter_sheet.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/controllers/crm_reports_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

export 'package:wa_crm_mobile/features/crm/reports/domain/models/crm_report_model.dart';

class CrmReportsScreen extends ConsumerWidget {
  const CrmReportsScreen({super.key});

  Future<void> _openFilterSheet(BuildContext context, WidgetRef ref) async {
    final state = ref.read(crmReportsControllerProvider);
    final controller = ref.read(crmReportsControllerProvider.notifier);
    final picked = await showAppBottomSheet<DashboardFilterSelection>(
      context,
      builder: (_) => CrmDashboardFilterSheet(
        initialPeriod: state.period,
        initialPipelineId: state.pipelineId,
        initialOwnerId: state.ownerId,
        pipelines: state.pipelines,
        owners: state.owners,
      ),
    );
    if (picked != null) {
      await controller.applyFilters(
        period: picked.period,
        pipelineId: picked.pipelineId,
        ownerId: picked.ownerId,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!can(ref, 'crm.report.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('CRM Reports')),
        body: const NoAccessView(moduleName: 'CRM Reports'),
      );
    }

    final state = ref.watch(crmReportsControllerProvider);
    final controller = ref.read(crmReportsControllerProvider.notifier);
    final filterCount = state.activeFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CRM Reports'),
        actions: [
          IconButton(
            tooltip: 'Filter reports',
            onPressed: () => _openFilterSheet(context, ref),
            icon: Badge(
              isLabelVisible: filterCount > 0,
              label: Text('$filterCount'),
              child: Icon(
                Icons.tune_rounded,
                color: filterCount > 0 ? AppColors.accent(context) : null,
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.load,
        child: _buildBody(context, state, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CrmReportsControllerState state,
    CrmReportsController controller,
  ) {
    if (state.isLoading && state.data == null) return const AppLoader();
    if (state.errorMessage != null && state.data == null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final r = state.data;
    if (r == null) {
      return const AppEmptyState(
        icon: Icons.bar_chart_rounded,
        title: 'No report data',
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            AppBadge(label: state.period.label),
            if (r.pipelineName != null && r.pipelineName!.isNotEmpty)
              AppBadge(label: r.pipelineName!),
          ],
        ),
        const SizedBox(height: AppSpacing.md),

        // 5 KPI cards (matching web exact metrics & trend labels)
        SizedBox(
          height: 136,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              SizedBox(
                width: 142,
                child: CrmKpiCard(
                  label: 'New deals',
                  value: '${r.newDeals}',
                  subtitle: r.newDealsMetric.trendLabel(),
                  icon: Icons.fiber_new_rounded,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: 142,
                child: CrmKpiCard(
                  label: 'Won deals',
                  value: '${r.wonDeals}',
                  subtitle: r.wonDealsMetric.trendLabel(),
                  icon: Icons.emoji_events_outlined,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: 142,
                child: CrmKpiCard(
                  label: 'Lost deals',
                  value: '${r.lostDeals}',
                  subtitle: r.lostDealsMetric.trendLabel(),
                  icon: Icons.cancel_outlined,
                  color: AppColors.danger,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: 148,
                child: CrmKpiCard(
                  label: 'Won revenue',
                  value: CrmFormatters.formatPaise(r.wonRevenuePaise),
                  subtitle: r.wonRevenueMetric.trendLabel(),
                  icon: Icons.currency_rupee_rounded,
                  color: AppColors.success700,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              SizedBox(
                width: 136,
                child: CrmKpiCard(
                  label: 'Win rate',
                  value: '${r.winRate.toStringAsFixed(0)}%',
                  subtitle: r.conversionRateMetric.trendLabel(),
                  icon: Icons.percent_rounded,
                  color: AppColors.info,
                ),
              ),
            ],
          ),
        ),

        // Funnel
        if (r.funnel.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Funnel${r.pipelineName != null ? ' · ${r.pipelineName}' : ''}',
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                ...r.funnel.map(
                  (stage) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                stage.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Text(
                              '${stage.reached} (${stage.pctOfFirst.toStringAsFixed(0)}%)',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.subtitle(context),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: (stage.pctOfFirst / 100).clamp(0.0, 1.0),
                            minHeight: 7,
                            color: AppColors.accent(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        // Stage Times
        if (r.stageTimes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Average time in stage',
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...r.stageTimes.map(
                  (st) => AppInfoRow(
                    st.name,
                    '${st.avgHours > 0 ? '${st.avgHours.toStringAsFixed(1)}h' : '—'} / ${st.slaLabel} · ${st.moves} moves',
                  ),
                ),
              ],
            ),
          ),
        ],

        // Owner performance
        if (r.owners.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Owner performance',
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...r.owners.map(
                  (o) => AppInfoRow(
                    o.ownerName,
                    '${o.deals} deals · ${o.wonCount} won · ${CrmFormatters.formatPaise(o.wonValuePaise)}',
                  ),
                ),
              ],
            ),
          ),
        ],

        // By source
        if (r.sources.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'By source',
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...r.sources.map(
                  (s) => AppInfoRow(
                    s.displayLabel,
                    '${s.deals} deals · ${s.winRate.toStringAsFixed(0)}% won · ${CrmFormatters.formatPaise(s.wonValuePaise)}',
                  ),
                ),
              ],
            ),
          ),
        ],

        // By channel
        if (r.channels.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'By channel',
                  style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...r.channels.map(
                  (c) => AppInfoRow(
                    c.label == 'unknown' ? 'Not set' : c.displayLabel,
                    '${c.deals} deals · ${c.winRate.toStringAsFixed(0)}% won · ${CrmFormatters.formatPaise(c.wonValuePaise)}',
                  ),
                ),
              ],
            ),
          ),
        ],

        // Lost reasons
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Lost reasons',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (r.lostReasons.isEmpty)
                Text(
                  'No deals lost in this period.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle(context),
                  ),
                )
              else
                ...r.lostReasons.map(
                  (lr) => AppInfoRow(
                    lr['reason']?.toString() ?? 'Other',
                    '${lr['count'] ?? 0}',
                  ),
                ),
            ],
          ),
        ),

        // Activity summary
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Activity',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  AppBadge(label: '${r.totalLoggedActivities} logged'),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInfoRow('Tasks created', '${r.tasksCreated}'),
              AppInfoRow('Completed', '${r.tasksCompleted}'),
              AppInfoRow('Due today', '${r.tasksDueToday}'),
              AppInfoRow('Overdue', '${r.tasksOverdue}'),
              if (r.activityByType.isNotEmpty) ...[
                const Divider(height: AppSpacing.lg),
                ...r.activityByType.map(
                  (a) => AppInfoRow(a.displayLabel, '${a.count}'),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
