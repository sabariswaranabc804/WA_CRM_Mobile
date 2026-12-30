import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';
import 'package:wa_crm_mobile/features/crm/ads/presentation/controllers/crm_ads_controller.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_kpi_card.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Tab 1: Analytics (6 exact KPI cards + Campaign performance).
class CrmAdsAnalyticsTab extends StatelessWidget {
  final CrmAdsControllerState state;
  final Future<void> Function() onRefresh;

  const CrmAdsAnalyticsTab({
    super.key,
    required this.state,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final a = state.analytics;
    if (a == null) {
      return const AppEmptyState(
        icon: Icons.analytics_outlined,
        title: 'No ads analytics',
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
            childAspectRatio: 1.32,
            children: [
              CrmKpiCard(
                label: 'AD SPEND',
                value: CrmFormatters.formatPaise(a.spendPaise),
                subtitle:
                    a.spendPaise == 0 ? 'No spend recorded yet' : null,
                icon: Icons.payments_outlined,
              ),
              CrmKpiCard(
                label: 'LEADS',
                value: '${a.leads}',
                subtitle: 'from ${a.clicks} clicks',
                icon: Icons.person_add_alt_outlined,
                color: AppColors.info,
              ),
              CrmKpiCard(
                label: 'PURCHASES',
                value: '${a.wonLeads}',
                icon: Icons.shopping_bag_outlined,
                color: AppColors.success,
              ),
              CrmKpiCard(
                label: 'COST PER LEAD',
                value: a.cplPaise == null
                    ? '—'
                    : CrmFormatters.formatPaise(a.cplPaise),
                subtitle:
                    a.cplPaise == null ? 'No leads in this range' : null,
                icon: Icons.trending_down_rounded,
                color: AppColors.warning,
              ),
              CrmKpiCard(
                label: 'COST PER PURCHASE',
                value: a.cpaPaise == null
                    ? '—'
                    : CrmFormatters.formatPaise(a.cpaPaise),
                subtitle: a.cpaPaise == null ? 'Nothing closed yet' : null,
                icon: Icons.receipt_long_outlined,
                color: AppColors.info,
              ),
              CrmKpiCard(
                label: 'ROAS',
                value: a.roas == null ? '—' : '${a.roas!.toStringAsFixed(2)}x',
                subtitle: a.roas == null ? 'Needs recorded spend' : null,
                icon: Icons.trending_up_rounded,
                color: AppColors.success,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const Text(
            'Campaign performance',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: AppSpacing.sm),
          if (a.campaigns.isEmpty)
            const AppEmptyState(
              icon: Icons.campaign_outlined,
              title: 'No ad activity in this range.',
              message:
                  'Clicks appear here as soon as someone opens a chat from a Click-to-WhatsApp ad.',
            )
          else ...[
            AppBarChartCard(
              title: 'Clicks, leads & purchases',
              trailingLabel: '${a.campaigns.length} campaigns',
              series: [
                AppBarSeries(label: 'Clicks', color: AppColors.info),
                AppBarSeries(label: 'Leads', color: AppColors.warning),
                AppBarSeries(label: 'Purchases', color: AppColors.success),
              ],
              groups: a.campaigns
                  .map(
                    (c) => AppBarGroup(
                      label: c.name,
                      tooltipTitle:
                          '${c.name} · ${CrmFormatters.formatPaise(c.spendPaise)}',
                      values: [
                        c.clicks.toDouble(),
                        c.leads.toDouble(),
                        c.wonLeads.toDouble(),
                      ],
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: AppSpacing.md),
            ...a.campaigns.map((c) => _CampaignCard(campaign: c)),
          ],
        ],
      ),
    );
  }
}

/// Tab 2: Click-to-WhatsApp Conversations.
class CrmAdsConversationsTab extends StatelessWidget {
  final CrmAdsControllerState state;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onResetFilters;
  final Future<void> Function() onRefresh;

  const CrmAdsConversationsTab({
    super.key,
    required this.state,
    required this.searchController,
    required this.onSearchChanged,
    required this.onResetFilters,
    required this.onRefresh,
  });

  String _outcomeLabel(String key) {
    return switch (key) {
      'open' => 'Lead open',
      'won' => 'Lead won',
      'lost' => 'Lead lost',
      'none' => 'No lead created',
      _ => 'Any outcome',
    };
  }

  String _campaignName(String id) {
    final match = state.campaigns.where((c) => c.id == id);
    return match.isNotEmpty ? match.first.name : 'Campaign';
  }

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
            hint: 'Search by name, phone, or ad headline…',
            prefixIcon: Icons.search_rounded,
            onChanged: onSearchChanged,
          ),
        ),
        if (state.leadStatusFilter != 'all' || state.campaignFilter != 'all')
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [
                  if (state.leadStatusFilter != 'all')
                    AppBadge(label: _outcomeLabel(state.leadStatusFilter)),
                  if (state.campaignFilter != 'all')
                    AppBadge(label: _campaignName(state.campaignFilter)),
                ],
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            0,
          ),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Click-to-WhatsApp conversations',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
              ),
              AppBadge(label: '${state.conversationsTotal} clicks'),
            ],
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: onRefresh,
            child: state.conversations.isEmpty
                ? ListView(
                    children: [
                      AppEmptyState(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'No ad-driven conversations in this range.',
                        message:
                            'A chat lands here the moment someone taps the WhatsApp button on one of your ads.',
                        action: state.hasAnyConvFilter
                            ? OutlinedButton.icon(
                                onPressed: onResetFilters,
                                icon: const Icon(
                                  Icons.filter_alt_off_outlined,
                                  size: 18,
                                ),
                                label: const Text('Clear filters'),
                              )
                            : null,
                      ),
                    ],
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    itemCount: state.conversations.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (_, i) {
                      final conv = state.conversations[i];
                      return AppCard(
                        margin: EdgeInsets.zero,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    conv.contactName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                if (conv.leadStatus != null)
                                  AppBadge.status(conv.leadStatus!),
                              ],
                            ),
                            const SizedBox(height: 4),
                            if (conv.phone != null && conv.phone!.isNotEmpty)
                              AppInfoRow('Phone', conv.phone!),
                            if (conv.adHeadline != null &&
                                conv.adHeadline!.isNotEmpty)
                              AppInfoRow('Ad', conv.adHeadline!),
                            if (conv.campaignName != null &&
                                conv.campaignName!.isNotEmpty)
                              AppInfoRow('Campaign', conv.campaignName!),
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

/// Tab 3: Campaigns list.
class CrmAdsCampaignsTab extends StatelessWidget {
  final List<CrmAdCampaign> campaigns;
  final bool canManage;
  final VoidCallback onCreateCampaign;
  final ValueChanged<CrmAdCampaign>? onDeleteCampaign;
  final Future<void> Function() onRefresh;

  const CrmAdsCampaignsTab({
    super.key,
    required this.campaigns,
    required this.canManage,
    required this.onCreateCampaign,
    this.onDeleteCampaign,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: campaigns.isEmpty
          ? ListView(
              children: [
                AppEmptyState(
                  icon: Icons.campaign_outlined,
                  title: 'No campaigns yet.',
                  message:
                      'Clicks are still attributed without one — create a campaign to record spend beside them.',
                  action: canManage
                      ? FilledButton.icon(
                          onPressed: onCreateCampaign,
                          icon: const Icon(Icons.add_rounded, size: 18),
                          label: const Text('New campaign'),
                        )
                      : null,
                ),
              ],
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                96,
              ),
              itemCount: campaigns.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (_, i) => _CampaignCard(
                campaign: campaigns[i],
                onDelete: canManage && onDeleteCampaign != null
                    ? () => onDeleteCampaign!(campaigns[i])
                    : null,
              ),
            ),
    );
  }
}

class _CampaignCard extends StatelessWidget {
  final CrmAdCampaign campaign;
  final VoidCallback? onDelete;

  const _CampaignCard({required this.campaign, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
                    campaign.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                AppBadge.status(campaign.status),
                if (onDelete != null)
                  IconButton(
                    tooltip: 'Delete campaign',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 19,
                      color: AppColors.danger,
                    ),
                    onPressed: onDelete,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            AppInfoRow('Platform', campaign.platform.toUpperCase()),
            AppInfoRow('Spend', CrmFormatters.formatPaise(campaign.spendPaise)),
            AppInfoRow('Leads', '${campaign.leads} (${campaign.wonLeads} won)'),
            if (campaign.adIds.isNotEmpty)
              AppInfoRow('Ad IDs', '${campaign.adIds.length} mapped'),
          ],
        ),
      ),
    );
  }
}
