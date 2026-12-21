import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/controllers/crm_dashboard_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CrmDashboardScreen extends ConsumerWidget {
  const CrmDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(crmDashboardControllerProvider);
    final controller = ref.read(crmDashboardControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CRM Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.date_range_rounded),
            tooltip: 'Select period',
            onPressed: () async {
              final picked = await showAppSelectSheet<CrmPeriod>(
                context,
                title: 'Select period',
                selectedValue: state.period,
                options: CrmPeriod.values
                    .map((p) => AppSelectOption(value: p, label: p.label))
                    .toList(),
              );
              if (picked != null) controller.setPeriod(picked);
            },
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
    CrmDashboardState state,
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
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: [
        Row(
          children: [
            AppBadge(label: state.period.label),
            if (data.pipelineName != null && data.pipelineName!.isNotEmpty) ...[
              const SizedBox(width: AppSpacing.sm),
              AppBadge(label: data.pipelineName!),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: 1.4,
          children: [
            CrmKpiCard(
              label: 'New deals',
              value: '${k.newDeals}',
              icon: Icons.fiber_new_rounded,
            ),
            CrmKpiCard(
              label: 'Open deals',
              value: '${k.openDeals}',
              subtitle: '${CrmFormatters.formatPaise(k.openValuePaise)} in pipeline',
              icon: Icons.work_outline_rounded,
              color: AppColors.info,
            ),
            CrmKpiCard(
              label: 'Won deals',
              value: '${k.wonDeals}',
              subtitle: '${k.conversionRate.toStringAsFixed(0)}% win rate',
              icon: Icons.emoji_events_outlined,
              color: AppColors.success,
            ),
            CrmKpiCard(
              label: 'Won revenue',
              value: CrmFormatters.formatPaise(k.wonRevenuePaise),
              icon: Icons.currency_rupee_rounded,
              color: AppColors.success700,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          margin: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Summary',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInfoRow('Won vs Lost', '${data.wonCount} won • ${data.lostCount} lost'),
              AppInfoRow('Overdue deals', '${k.overdueDeals}'),
              AppInfoRow("Today's tasks", '${data.todayTasksTotal}'),
              AppInfoRow('Pending follow-ups', '${data.pendingFollowUpsTotal}'),
            ],
          ),
        ),
        if (data.funnel.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Deal Conversion Funnel',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.md),
                ...data.funnel.map(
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
                            value: (stage.pctOfFirst / 100).clamp(0, 1),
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
        if (data.owners.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Agent Performance',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...data.owners.map(
                  (o) => AppInfoRow(
                    o.ownerName,
                    '${o.deals} deals • ${o.wonCount} won • ${CrmFormatters.formatPaise(o.wonValuePaise)}',
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
