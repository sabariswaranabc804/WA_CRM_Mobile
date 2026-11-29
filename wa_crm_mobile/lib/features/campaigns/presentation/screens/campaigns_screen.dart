import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/screens/campaign_detail_screen.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/screens/create_campaign_wizard.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CampaignsScreen extends ConsumerStatefulWidget {
  const CampaignsScreen({super.key});

  @override
  ConsumerState<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends ConsumerState<CampaignsScreen> {
  final _scrollController = ScrollController();

  static const _statuses = ['all', 'sending', 'scheduled', 'completed', 'draft'];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(campaignsControllerProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(campaignsControllerProvider);
    final subtitleColor = AppColors.subtitle(context);

    ref.listen(campaignsControllerProvider, (previous, next) {
      if (next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage &&
          next.errorMessage!.isNotEmpty) {
        showAppSnack(context, next.errorMessage!, isError: true);
        ref.read(campaignsControllerProvider.notifier).clearError();
      }
    });

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('Campaigns', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: () {
              ref.read(campaignsControllerProvider.notifier).loadCampaigns(refresh: true);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'New Campaign',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const CreateCampaignWizard()),
          );
        },
        child: const Icon(Icons.add_rounded),
      ),
      body: Column(
        children: [
          // Filter Chips
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: 6),
              itemCount: _statuses.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (ctx, idx) {
                final s = _statuses[idx];
                final isSelected = state.selectedStatus == s;
                return ChoiceChip(
                  label: Text(s[0].toUpperCase() + s.substring(1)),
                  selected: isSelected,
                  onSelected: (_) {
                    ref.read(campaignsControllerProvider.notifier).changeStatus(s);
                  },
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          // Campaigns List
          Expanded(
            child: AppAsyncListView<Campaign>(
              isLoading: state.isLoading,
              items: state.campaigns,
              error: state.errorMessage,
              onRetry: () => ref.read(campaignsControllerProvider.notifier).loadCampaigns(refresh: true),
              emptyState: const AppEmptyState(
                icon: Icons.campaign_outlined,
                title: 'No Campaigns Found',
                message: 'Launch WhatsApp template broadcasts to reach your customers at scale.',
              ),
              itemBuilder: (context, campaign, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xs),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CampaignDetailScreen(campaignId: campaign.id),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  campaign.name,
                                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                                ),
                              ),
                              _statusBadge(campaign.status),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.bookmark_border_rounded, size: 14, color: subtitleColor),
                              const SizedBox(width: 4),
                              Text(
                                campaign.templateName ?? 'Custom Template',
                                style: TextStyle(fontSize: 12.5, color: subtitleColor),
                              ),
                              const SizedBox(width: 12),
                              Icon(Icons.people_outline, size: 14, color: subtitleColor),
                              const SizedBox(width: 4),
                              Text(
                                campaign.contactListName ?? 'Audience',
                                style: TextStyle(fontSize: 12.5, color: subtitleColor),
                              ),
                            ],
                          ),
                          if (campaign.stats != null && campaign.stats!.total > 0) ...[
                            const SizedBox(height: 10),
                            LinearProgressIndicator(
                              value: campaign.stats!.total > 0
                                  ? (campaign.stats!.delivered + campaign.stats!.read) / campaign.stats!.total
                                  : 0,
                              backgroundColor: AppColors.slate200,
                              color: AppColors.primary500,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Sent: ${campaign.stats!.sent}/${campaign.stats!.total}',
                                  style: TextStyle(fontSize: 11, color: subtitleColor),
                                ),
                                Text(
                                  'Read: ${campaign.stats!.read}',
                                  style: TextStyle(fontSize: 11, color: subtitleColor, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    Color color;
    switch (status.toLowerCase()) {
      case 'completed':
        color = AppColors.success;
        break;
      case 'sending':
        color = AppColors.info;
        break;
      case 'scheduled':
        color = AppColors.warning;
        break;
      case 'paused':
      case 'cancelled':
        color = AppColors.danger;
        break;
      default:
        color = AppColors.neutral;
    }
    return AppBadge(
      label: status.toUpperCase(),
      color: color,
    );
  }
}
