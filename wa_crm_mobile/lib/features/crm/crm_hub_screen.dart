import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/activities/presentation/screens/crm_activities_screen.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/screens/crm_ads_screen.dart';
import 'package:wa_crm_mobile/features/crm/dashboard/presentation/screens/crm_dashboard_screen.dart';
import 'package:wa_crm_mobile/features/crm/deals/presentation/screens/crm_deals_screen.dart';
import 'package:wa_crm_mobile/features/crm/documents/presentation/screens/crm_documents_screen.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/screens/crm_leads_screen.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/presentation/screens/crm_pipelines_screen.dart';
import 'package:wa_crm_mobile/features/crm/reports/presentation/screens/crm_reports_screen.dart';
import 'package:wa_crm_mobile/features/crm/setup/presentation/screens/crm_setup_screen.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class _CrmModuleItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String permission;
  final WidgetBuilder? builder;

  const _CrmModuleItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.permission,
    this.builder,
  });
}

/// Lightweight, permission-gated CRM Hub launching each sub-module lazily.
class CrmHubScreen extends ConsumerWidget {
  const CrmHubScreen({super.key});

  static final List<_CrmModuleItem> _items = [
    _CrmModuleItem(
      title: 'CRM Dashboard',
      subtitle: 'KPIs, funnel, revenue & agent performance',
      icon: Icons.dashboard_outlined,
      color: AppColors.primary,
      permission: 'crm.view',
      builder: (_) => const CrmDashboardScreen(),
    ),
    _CrmModuleItem(
      title: 'Leads',
      subtitle: 'Pre-qualification enquiries, score & follow-ups',
      icon: Icons.person_search_outlined,
      color: AppColors.info,
      permission: 'crm_lead.view',
      builder: (_) => const CrmLeadsScreen(),
    ),
    _CrmModuleItem(
      title: 'Deals',
      subtitle: 'Sales pipeline, Kanban & deal timeline',
      icon: Icons.view_kanban_outlined,
      color: AppColors.warning,
      permission: 'lead.view',
      builder: (_) => const CrmDealsScreen(),
    ),
    _CrmModuleItem(
      title: 'Activities',
      subtitle: 'Tasks, meetings & unified calls',
      icon: Icons.task_alt_rounded,
      color: AppColors.success,
      permission: 'appointment.view',
      builder: (_) => const CrmActivitiesScreen(),
    ),
    _CrmModuleItem(
      title: 'Documents',
      subtitle: 'Contracts, proposals, invoices & files',
      icon: Icons.folder_outlined,
      color: AppColors.info,
      permission: 'crm_document.view',
      builder: (_) => const CrmDocumentsScreen(),
    ),
    _CrmModuleItem(
      title: 'Ads',
      subtitle: 'Click-to-WhatsApp spend, CPL & ROAS',
      icon: Icons.campaign_outlined,
      color: AppColors.warning,
      permission: 'ads.view',
      builder: (_) => const CrmAdsScreen(),
    ),
    _CrmModuleItem(
      title: 'Pipelines',
      subtitle: 'Stages, probabilities & SLA hours',
      icon: Icons.alt_route_rounded,
      color: AppColors.primary,
      permission: 'pipeline.manage',
      builder: (_) => const CrmPipelinesScreen(),
    ),
    _CrmModuleItem(
      title: 'CRM Reports',
      subtitle: 'Funnel, stage times, sources & CSV exports',
      icon: Icons.bar_chart_rounded,
      color: AppColors.success700,
      permission: 'crm.report.view',
      builder: (_) => const CrmReportsScreen(),
    ),
    _CrmModuleItem(
      title: 'CRM Setup',
      subtitle: 'Routing, sources, statuses & reasons',
      icon: Icons.tune_rounded,
      color: AppColors.neutral,
      permission: 'settings.manage',
      builder: (_) => const CrmSetupScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = _items.where((m) => can(ref, m.permission)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('CRM')),
      body: visible.isEmpty
          ? const AppEmptyState(
              icon: Icons.lock_outline_rounded,
              title: 'No CRM Access',
              message:
                  'Ask your workspace admin to grant CRM permissions to access these modules.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.lg),
              itemCount: visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (ctx, i) {
                final item = visible[i];
                final isReady = item.builder != null;
                return AppCard(
                  margin: EdgeInsets.zero,
                  onTap: isReady
                      ? () => Navigator.of(ctx).push(
                            MaterialPageRoute(builder: item.builder!),
                          )
                      : () => showAppSnack(
                            ctx,
                            '${item.title} is scheduled in the next CRM wave.',
                          ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: item.color.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Icon(item.icon, color: item.color, size: 22),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.subtitle,
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.subtitle(ctx),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isReady)
                        const Icon(Icons.chevron_right_rounded, size: 22)
                      else
                        const AppBadge(label: 'Soon'),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
