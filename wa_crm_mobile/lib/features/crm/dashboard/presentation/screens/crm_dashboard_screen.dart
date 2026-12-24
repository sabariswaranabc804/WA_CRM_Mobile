import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/controllers/crm_dashboard_controller.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/widgets/crm_dashboard_filter_sheet.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deal_detail_screen.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deals_screen.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/screens/crm_reports_screen.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_chart_helpers.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDashboardScreen extends ConsumerWidget {
  const CrmDashboardScreen({super.key});

  Future<void> _openFilterSheet(BuildContext context, WidgetRef ref) async {
    final state = ref.read(crmDashboardControllerProvider);
    final controller = ref.read(crmDashboardControllerProvider.notifier);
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
    if (!can(ref, 'crm.view')) {
      return Scaffold(
        appBar: AppBar(title: const Text('CRM Dashboard')),
        body: const NoAccessView(moduleName: 'CRM Dashboard'),
      );
    }

    final state = ref.watch(crmDashboardControllerProvider);
    final controller = ref.read(crmDashboardControllerProvider.notifier);
    final filterCount = state.activeFilterCount;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CRM Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Filter dashboard',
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
        child: _buildBody(context, ref, state, controller),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    CrmDashboardControllerState state,
    CrmDashboardController controller,
  ) {
    if (state.isLoading && state.data == null) {
      return const AppLoader();
    }
    if (state.errorMessage != null && state.data == null) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: controller.load,
      );
    }
    final data = state.data;
    if (data == null) {
      return const AppEmptyState(
        icon: Icons.analytics_outlined,
        title: 'No dashboard data',
      );
    }

    final k = data.kpis;
    final totalSourceDeals =
        data.sources.fold<int>(0, (sum, s) => sum + s.deals);
    final winRateLabel = '${k.conversionRate.toStringAsFixed(0)}% win rate';

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        AppSpacing.xxl,
      ),
      children: [
        // Active filter chips
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            AppBadge(label: state.period.label),
            if (data.pipelineName != null && data.pipelineName!.isNotEmpty)
              AppBadge(label: data.pipelineName!),
            if (state.ownerId != null && state.ownerId!.isNotEmpty)
              AppBadge(
                label: state.ownerId == 'me'
                    ? 'Owner: Me'
                    : state.ownerId == 'unassigned'
                        ? 'Owner: Unassigned'
                        : 'Owner filtered',
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),

        // 4 KPI Cards (matching web exact labels & trend text)
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: 1.32,
          children: [
            CrmKpiCard(
              label: 'New deals',
              value: '${k.newDeals}',
              subtitle: k.newDealsTrend,
              icon: Icons.fiber_new_rounded,
            ),
            CrmKpiCard(
              label: 'Open deals',
              value: '${k.openDeals}',
              subtitle:
                  '${CrmFormatters.formatPaise(k.openValuePaise)} in pipeline',
              icon: Icons.work_outline_rounded,
              color: AppColors.info,
            ),
            CrmKpiCard(
              label: 'Won deals',
              value: '${k.wonDeals}',
              subtitle: k.wonDealsTrend,
              icon: Icons.emoji_events_outlined,
              color: AppColors.success,
            ),
            CrmKpiCard(
              label: 'Won revenue',
              value: CrmFormatters.formatPaise(k.wonRevenuePaise),
              subtitle: k.wonRevenueTrend,
              icon: Icons.currency_rupee_rounded,
              color: AppColors.success700,
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.lg),

        // 1. Deal conversion funnel
        AppBarChartCard(
          title: 'Deal conversion funnel',
          trailingLabel: winRateLabel,
          emptyMessage: 'No deals created in this period.',
          series: [
            AppBarSeries(
              label: 'Reached',
              color: AppColors.accent(context),
            ),
          ],
          groups: data.funnel
              .map(
                (stage) => AppBarGroup(
                  label: stage.name,
                  tooltipTitle:
                      '${stage.name} (${stage.pctOfFirst.toStringAsFixed(0)}%)',
                  values: [stage.reached.toDouble()],
                ),
              )
              .toList(),
        ),

        const SizedBox(height: AppSpacing.lg),

        // 2. Sales pipeline snapshot
        if (data.pipelineSnapshot.isNotEmpty) ...[
          _SectionHeader(
            title:
                'Sales pipeline${data.pipelineName != null ? ' · ${data.pipelineName}' : ''} (${CrmFormatters.formatPaise(k.openValuePaise)})',
            actionLabel: can(ref, 'lead.view') ? 'View pipeline' : null,
            onAction: can(ref, 'lead.view')
                ? () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const CrmDealsScreen(),
                      ),
                    )
                : null,
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 152,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: data.pipelineSnapshot.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
              itemBuilder: (ctx, i) {
                final col = data.pipelineSnapshot[i];
                return SizedBox(
                  width: 196,
                  child: AppCard(
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                col.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            AppBadge(label: '${col.count}'),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          CrmFormatters.formatPaise(col.valuePaise),
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppColors.subtitle(ctx),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Expanded(
                          child: col.deals.isEmpty
                              ? Center(
                                  child: Text(
                                    'No deals',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.subtitle(ctx),
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  itemCount: col.deals.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 6),
                                  itemBuilder: (_, di) {
                                    final deal = col.deals[di];
                                    return InkWell(
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.sm,
                                      ),
                                      onTap: () => Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (_) => CrmDealDetailScreen(
                                            dealId: deal.id,
                                          ),
                                        ),
                                      ),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.sm,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.accent(ctx)
                                              .withValues(alpha: 0.08),
                                          borderRadius: BorderRadius.circular(
                                            AppRadius.sm,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                deal.title,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              CrmFormatters.formatPaise(
                                                deal.valuePaise,
                                              ),
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.accent(ctx),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],

        // 3. Deal sources
        AppPieChartCard(
          title: 'Deal sources',
          trailingLabel:
              totalSourceDeals > 0 ? '$totalSourceDeals deals' : null,
          slices: List.generate(data.sources.length, (i) {
            final src = data.sources[i];
            return AppPieSlice(
              label: src.displayLabel,
              value: src.deals.toDouble(),
              color: CrmChartHelpers.paletteColor(i),
              icon: CrmChartHelpers.sourceIcon(src.label),
            );
          }),
        ),

        const SizedBox(height: AppSpacing.lg),

        // 4. Agent performance (scannable mobile cards)
        _SectionHeader(
          title: 'Agent performance',
          actionLabel: can(ref, 'crm.report.view') ? 'Reports' : null,
          onAction: can(ref, 'crm.report.view')
              ? () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CrmReportsScreen(),
                    ),
                  )
              : null,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (data.owners.isEmpty)
          AppCard(
            margin: EdgeInsets.zero,
            child: Text(
              'No data',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.subtitle(context),
              ),
            ),
          )
        else
          ...data.owners.map(
            (o) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: AppCard(
                margin: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppAvatar(
                          name: o.ownerName,
                          id: (o.ownerId ?? o.ownerName).hashCode,
                          radius: 18,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            o.ownerName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        AppBadge(
                          label: '${o.winRate.toStringAsFixed(0)}% win',
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _CompactStat(
                            label: 'Deals',
                            value: '${o.deals}',
                          ),
                        ),
                        Expanded(
                          child: _CompactStat(
                            label: 'Won',
                            value: '${o.wonCount}',
                          ),
                        ),
                        Expanded(
                          child: _CompactStat(
                            label: 'Revenue',
                            value: CrmFormatters.formatPaise(o.wonValuePaise),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

        const SizedBox(height: AppSpacing.lg),

        // 5. Won vs lost deals
        AppPieChartCard(
          title: 'Won vs lost deals',
          trailingLabel: (data.wonCount + data.lostCount) > 0
              ? '${data.wonCount + data.lostCount} closed'
              : null,
          chartHeight: 200,
          slices: [
            AppPieSlice(
              label: 'Won',
              value: data.wonCount.toDouble(),
              color: AppColors.success,
              icon: Icons.emoji_events_outlined,
            ),
            AppPieSlice(
              label: 'Lost',
              value: data.lostCount.toDouble(),
              color: AppColors.danger,
              icon: Icons.cancel_outlined,
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.lg),

        // 6. Today's activities
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader(
                title: "Today's activities (${data.todayTasksTotal})",
                actionLabel: 'View all',
                onAction: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CrmDealsScreen()),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (data.todayTasksTotal == 0 || data.todayTasksItems.isEmpty)
                Text(
                  'Nothing due today.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle(context),
                  ),
                )
              else
                ...data.todayTasksItems.map(
                  (t) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: AppInfoRow(
                      t['title']?.toString() ?? 'Task',
                      t['status']?.toString() ?? '',
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        // 7. Pending follow-ups
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionHeader(
                title: 'Pending follow-ups (${data.pendingFollowUpsTotal})',
                actionLabel: 'View all',
                onAction: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CrmDealsScreen()),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (data.pendingFollowUpsTotal == 0 ||
                  data.pendingFollowUpsItems.isEmpty)
                Text(
                  'No pending follow-ups for the next 7 days.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.subtitle(context),
                  ),
                )
              else
                ...data.pendingFollowUpsItems.map(
                  (f) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: AppInfoRow(
                      f['title']?.toString() ?? 'Follow-up',
                      f['due_at']?.toString() ?? '',
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            ),
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class _CompactStat extends StatelessWidget {
  final String label;
  final String value;

  const _CompactStat({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 11.5, color: AppColors.subtitle(context)),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
