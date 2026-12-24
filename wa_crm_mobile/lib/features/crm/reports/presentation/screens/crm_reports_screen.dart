import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/widgets/crm_dashboard_filter_sheet.dart';
import 'package:wa_crm_mobile/features/crm/reports/domain/models/crm_report_model.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/controllers/crm_reports_controller.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/widgets/crm_report_export_button.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_chart_helpers.dart';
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

  String _ownerChipLabel(CrmReportsControllerState state) {
    final id = state.ownerId;
    if (id == null || id.isEmpty) return '';
    if (id == 'me') return 'Owner: Me';
    if (id == 'unassigned') return 'Owner: Unassigned';
    final match = state.owners.where((o) => o.id == id);
    if (match.isNotEmpty) return 'Owner: ${match.first.name}';
    return 'Owner filtered';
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

    final ownerLabel = _ownerChipLabel(state);
    final trendBuckets = r.trend.buckets;
    final rangeSubtitle = r.comparisonRangeLabel;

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
            if (ownerLabel.isNotEmpty) AppBadge(label: ownerLabel),
          ],
        ),
        if (rangeSubtitle != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            rangeSubtitle,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.subtitle(context),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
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

        // 1. Deals created vs won (daily trend LineChart)
        const SizedBox(height: AppSpacing.lg),
        AppLineChartCard(
          title: 'Deals created vs won',
          headerAction: const CrmReportExportButton(
            section: CrmReportExportSection.trend,
          ),
          emptyMessage: 'No deal trend data in this period.',
          xLabels: trendBuckets.map((b) => b.shortLabel).toList(),
          series: [
            AppLineSeries(
              label: 'Created',
              color: AppColors.info,
              values: trendBuckets.map((b) => b.created.toDouble()).toList(),
            ),
            AppLineSeries(
              label: 'Won',
              color: AppColors.success,
              values: trendBuckets.map((b) => b.won.toDouble()).toList(),
            ),
          ],
        ),

        // 2. Funnel
        if (r.funnel.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppBarChartCard(
            title: 'Funnel${r.pipelineName != null ? ' · ${r.pipelineName}' : ''}',
            trailingLabel: '${r.winRate.toStringAsFixed(0)}% win rate',
            headerAction: const CrmReportExportButton(
              section: CrmReportExportSection.funnel,
            ),
            emptyMessage: 'No deals created in this period.',
            series: [
              AppBarSeries(
                label: 'Reached',
                color: AppColors.accent(context),
              ),
            ],
            groups: r.funnel
                .map(
                  (stage) => AppBarGroup(
                    label: stage.name,
                    tooltipTitle:
                        '${stage.name} (${stage.pctOfFirst.toStringAsFixed(0)}%)',
                    values: [stage.reached.toDouble()],
                  ),
                )
                .toList(),
            footer: r.funnelStepConversionText == null
                ? null
                : Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.background(context),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                    child: Text(
                      r.funnelStepConversionText!,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.subtitle(context),
                        height: 1.35,
                      ),
                    ),
                  ),
          ),
        ],

        // 3. Average time in stage
        if (r.stageTimes.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppBarChartCard(
            title: 'Average time in stage',
            headerAction: const CrmReportExportButton(
              section: CrmReportExportSection.stages,
            ),
            unitSuffix: 'h',
            emptyMessage: 'No stage transitions in this period.',
            series: [
              AppBarSeries(label: 'Avg hours', color: AppColors.info),
              AppBarSeries(label: 'SLA hours', color: AppColors.warning),
            ],
            groups: r.stageTimes
                .map(
                  (st) => AppBarGroup(
                    label: st.name,
                    tooltipTitle: '${st.name} · ${st.moves} moves',
                    values: [
                      st.avgHours,
                      (st.slaHours ?? 0).toDouble(),
                    ],
                  ),
                )
                .toList(),
            footer: Column(
              children: r.stageTimes
                  .map(
                    (st) => AppInfoRow(st.name, st.detailSummary),
                  )
                  .toList(),
            ),
          ),
        ],

        // 4. Owner performance
        if (r.owners.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppBarChartCard(
            title: 'Owner performance',
            headerAction: const CrmReportExportButton(
              section: CrmReportExportSection.owners,
            ),
            series: [
              AppBarSeries(label: 'Deals', color: AppColors.info),
              AppBarSeries(label: 'Won', color: AppColors.success),
            ],
            groups: r.owners
                .map(
                  (o) => AppBarGroup(
                    label: o.ownerName,
                    tooltipTitle:
                        '${o.ownerName} · ${CrmFormatters.formatPaise(o.wonValuePaise)}',
                    values: [
                      o.deals.toDouble(),
                      o.wonCount.toDouble(),
                    ],
                  ),
                )
                .toList(),
            footer: Column(
              children: r.owners
                  .map(
                    (o) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          AppAvatar(
                            name: o.ownerName,
                            id: (o.ownerId ?? o.ownerName).hashCode,
                            radius: 15,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  o.ownerName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${o.deals} deals · ${o.wonCount} won · ${o.winRate.toStringAsFixed(0)}% · ${o.activities} acts',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: AppColors.subtitle(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            CrmFormatters.formatPaise(o.wonValuePaise),
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],

        // 5. By source
        if (r.sources.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppPieChartCard(
            title: 'By source',
            headerAction: const CrmReportExportButton(
              section: CrmReportExportSection.sources,
            ),
            slices: List.generate(r.sources.length, (i) {
              final s = r.sources[i];
              return AppPieSlice(
                label: s.displayLabel,
                value: s.deals.toDouble(),
                color: CrmChartHelpers.paletteColor(i),
                icon: CrmChartHelpers.sourceIcon(s.label),
                subtitle:
                    '${s.winRate.toStringAsFixed(0)}% won · ${CrmFormatters.formatPaise(s.wonValuePaise)}',
              );
            }),
          ),
        ],

        // 6. By channel
        if (r.channels.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppPieChartCard(
            title: 'By channel',
            headerAction: const CrmReportExportButton(
              section: CrmReportExportSection.channels,
            ),
            slices: List.generate(r.channels.length, (i) {
              final c = r.channels[i];
              final label = c.label == 'unknown' ? 'Not set' : c.displayLabel;
              return AppPieSlice(
                label: label,
                value: c.deals.toDouble(),
                color: CrmChartHelpers.paletteColor(i),
                icon: CrmChartHelpers.sourceIcon(c.label),
                subtitle:
                    '${c.winRate.toStringAsFixed(0)}% won · ${CrmFormatters.formatPaise(c.wonValuePaise)}',
              );
            }),
          ),
        ],

        // 7. Lost reasons
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Lost reasons',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  CrmReportExportButton(
                    section: CrmReportExportSection.lostReasons,
                  ),
                ],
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

        // 8. Activity summary (no CSV export button, matching web)
        const SizedBox(height: AppSpacing.lg),
        AppBarChartCard(
          title: 'Task activity',
          trailingLabel: '${r.totalLoggedActivities} logged',
          emptyMessage: 'No task activity in this period.',
          chartHeight: 190,
          series: [
            AppBarSeries(label: 'Tasks', color: AppColors.accent(context)),
          ],
          groups: [
            AppBarGroup(
              label: 'Created',
              values: [r.tasksCreated.toDouble()],
            ),
            AppBarGroup(
              label: 'Done',
              tooltipTitle: 'Completed',
              values: [r.tasksCompleted.toDouble()],
            ),
            AppBarGroup(
              label: 'Due today',
              values: [r.tasksDueToday.toDouble()],
            ),
            AppBarGroup(
              label: 'Overdue',
              values: [r.tasksOverdue.toDouble()],
            ),
          ],
          footer: Row(
            children: [
              Expanded(
                child: _TaskMiniTile(
                  label: 'Created',
                  value: r.tasksCreated,
                ),
              ),
              Expanded(
                child: _TaskMiniTile(
                  label: 'Done',
                  value: r.tasksCompleted,
                  color: AppColors.success,
                ),
              ),
              Expanded(
                child: _TaskMiniTile(
                  label: 'Today',
                  value: r.tasksDueToday,
                  color: AppColors.info,
                ),
              ),
              Expanded(
                child: _TaskMiniTile(
                  label: 'Overdue',
                  value: r.tasksOverdue,
                  color: AppColors.danger,
                ),
              ),
            ],
          ),
        ),
        if (r.activityByType.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppPieChartCard(
            title: 'Activity by type',
            trailingLabel: '${r.totalLoggedActivities} logged',
            slices: List.generate(r.activityByType.length, (i) {
              final a = r.activityByType[i];
              return AppPieSlice(
                label: a.displayLabel,
                value: a.count.toDouble(),
                color: CrmChartHelpers.paletteColor(i),
                icon: CrmChartHelpers.activityIcon(a.type),
              );
            }),
          ),
        ],
      ],
    );
  }
}

class _TaskMiniTile extends StatelessWidget {
  final String label;
  final int value;
  final Color? color;

  const _TaskMiniTile({
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: AppColors.subtitle(context),
          ),
        ),
      ],
    );
  }
}
