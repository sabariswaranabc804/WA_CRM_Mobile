import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/campaigns_controller_state.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/screens/campaign_detail_screen.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/screens/create_campaign_wizard.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CampaignsScreen extends ConsumerStatefulWidget {
  const CampaignsScreen({super.key});

  @override
  ConsumerState<CampaignsScreen> createState() => _CampaignsScreenState();
}

class _CampaignsScreenState extends ConsumerState<CampaignsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  static const _statusOptions = <FilterOption>[
    FilterOption(name: 'All', value: 'all'),
    FilterOption(name: 'Completed', value: 'completed'),
    FilterOption(name: 'Sending', value: 'sending'),
    FilterOption(name: 'Queued', value: 'queued'),
    FilterOption(name: 'Scheduled', value: 'scheduled'),
    FilterOption(name: 'Draft', value: 'draft'),
    FilterOption(name: 'Failed', value: 'failed'),
    FilterOption(name: 'Cancelled', value: 'cancelled'),
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position;
    if (pos.pixels >= pos.maxScrollExtent - 200) {
      ref.read(campaignsControllerProvider.notifier).loadMore();
    }
  }

  Future<void> _openCreateWizard() async {
    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const CreateCampaignWizard()),
    );
    if (created == true && mounted) {
      ref.read(campaignsControllerProvider.notifier).loadCampaigns(refresh: true);
    }
  }

  Future<void> _handleLaunch(Campaign c) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Launch Campaign?',
      message:
          'Send "${c.name}" to ${c.effectiveTotal} recipients via WhatsApp now?',
      confirmLabel: 'Launch Now',
    );
    if (!confirmed || !mounted) return;
    final err =
        await ref.read(campaignsControllerProvider.notifier).launchCampaign(c.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Campaign queued for delivery',
      isError: err != null,
    );
  }

  Future<void> _handleCancel(Campaign c) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Cancel Campaign?',
      message: 'Stop pending deliveries for "${c.name}"?',
      confirmLabel: 'Cancel Campaign',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final err =
        await ref.read(campaignsControllerProvider.notifier).cancelCampaign(c.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Campaign cancelled',
      isError: err != null,
    );
  }

  Future<void> _handleDelete(Campaign c) async {
    final confirmed = await showConfirmDialog(
      context,
      title: 'Delete Draft Campaign?',
      message: 'Delete "${c.name}" permanently?',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (!confirmed || !mounted) return;
    final err =
        await ref.read(campaignsControllerProvider.notifier).deleteCampaign(c.id);
    if (!mounted) return;
    showAppSnack(
      context,
      err ?? 'Campaign deleted',
      isError: err != null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(campaignsControllerProvider);
    final controller = ref.read(campaignsControllerProvider.notifier);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);
    final visible = state.filteredCampaigns;

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.surface(context),
        title: Text(
          'Campaigns',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: accent,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh campaigns',
            icon: Icon(
              Icons.sync_rounded,
              color: isDark ? AppColors.neutral200 : AppColors.slate700,
            ),
            onPressed: () => controller.loadCampaigns(refresh: true),
          ),
          const SizedBox(width: AppSpacing.xs),
        ],
      ),
      floatingActionButton: PermissionGate(
        permission: 'campaign.create',
        child: FloatingActionButton.extended(
        heroTag: 'new_campaign_fab',
        onPressed: _openCreateWizard,
        backgroundColor: accent,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.campaign_rounded),
        label: const Text(
          'New Campaign',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.xs,
              AppSpacing.lg,
              AppSpacing.xs,
            ),
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                color: isDark ? AppColors.gray800 : AppColors.slate100,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    size: 20,
                    color: AppColors.subtitle(context),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (v) {
                        setState(() {});
                        controller.search(v);
                      },
                      style: TextStyle(
                        fontSize: 14.5,
                        color: isDark ? Colors.white : AppColors.slate900,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search campaigns by name...',
                        hintStyle: TextStyle(
                          fontSize: 14.5,
                          color: AppColors.subtitle(context),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        _searchController.clear();
                        setState(() {});
                        controller.search('');
                      },
                      child: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Status Filter Chips
          const SizedBox(height: AppSpacing.xs),
          AppFilterBar(
            options: _statusOptions,
            selected: state.selectedStatus,
            onSelected: controller.selectStatus,
          ),

          // KPI Summary Strip
          if (state.campaigns.isNotEmpty) _KpiSummaryStrip(campaigns: state.campaigns),

          // Campaign List
          Expanded(
            child: _buildBody(context, state, visible, controller),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CampaignsControllerState state,
    List<Campaign> visible,
    CampaignsController controller,
  ) {
    if (state.isLoading && state.campaigns.isEmpty) {
      return const AppLoader();
    }

    if (state.errorMessage != null && state.campaigns.isEmpty) {
      return AppErrorState(
        message: state.errorMessage!,
        onRetry: () => controller.loadCampaigns(),
      );
    }

    if (visible.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => controller.loadCampaigns(refresh: true),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.14),
            AppEmptyState(
              icon: Icons.campaign_outlined,
              title: state.searchQuery.isNotEmpty
                  ? 'No matching campaigns'
                  : 'No campaigns found',
              message: state.searchQuery.isNotEmpty
                  ? 'Try another keyword or clear your search filter.'
                  : 'Create a WhatsApp broadcast campaign to reach a segment.',
              action: state.searchQuery.isNotEmpty
                  ? null
                  : AppButton(
                      label: 'Create Campaign',
                      icon: Icons.add_rounded,
                      onPressed: _openCreateWizard,
                    ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => controller.loadCampaigns(refresh: true),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.xs,
          AppSpacing.lg,
          96,
        ),
        itemCount: visible.length + (state.isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= visible.length) {
            return AppLoader.footer();
          }
          final c = visible[index];
          return _CampaignCard(
            campaign: c,
            onTap: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => CampaignDetailScreen(campaign: c),
                ),
              );
              if (mounted) {
                controller.loadCampaigns(refresh: true);
              }
            },
            onLaunch: c.canLaunch ? () => _handleLaunch(c) : null,
            onCancel: c.canCancel ? () => _handleCancel(c) : null,
            onDelete: c.canDelete ? () => _handleDelete(c) : null,
          );
        },
      ),
    );
  }
}

class _KpiSummaryStrip extends StatelessWidget {
  final List<Campaign> campaigns;

  const _KpiSummaryStrip({required this.campaigns});

  @override
  Widget build(BuildContext context) {
    final total = campaigns.length;
    final active = campaigns.where((c) => c.isLive).length;
    final completed = campaigns.where((c) => c.isCompleted).length;
    final totalSent = campaigns.fold<int>(0, (sum, c) => sum + c.effectiveSent);

    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface(context),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Row(
        children: [
          _KpiCell(label: 'Total', value: '$total', color: AppColors.info),
          _Divider(),
          _KpiCell(label: 'Live', value: '$active', color: AppColors.warning),
          _Divider(),
          _KpiCell(label: 'Completed', value: '$completed', color: AppColors.success),
          _Divider(),
          _KpiCell(
            label: 'Sent',
            value: '$totalSent',
            color: AppColors.accent(context),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
        height: 24,
        width: 1,
        color: AppColors.border(context),
      );
}

class _KpiCell extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _KpiCell({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.subtitle(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _CampaignCard extends StatelessWidget {
  final Campaign campaign;
  final VoidCallback onTap;
  final VoidCallback? onLaunch;
  final VoidCallback? onCancel;
  final VoidCallback? onDelete;

  const _CampaignCard({
    required this.campaign,
    required this.onTap,
    this.onLaunch,
    this.onCancel,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final c = campaign;
    final statusStyle = AppColors.statusColor(c.status);
    final accent = AppColors.accent(context);
    final hasActions = onLaunch != null || onCancel != null || onDelete != null;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  Icons.campaign_rounded,
                  color: accent,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${c.channel.toUpperCase()} • ${c.createdAt != null ? _formatDate(c.createdAt!) : 'Just now'}',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: AppColors.subtitle(context),
                      ),
                    ),
                  ],
                ),
              ),
              AppBadge.status(c.status),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          // Stats Grid: Audience | Sent | Delivered | Failed
          Row(
            children: [
              _StatPill(
                label: 'Audience',
                value: '${c.effectiveTotal}',
                color: AppColors.subtitle(context),
              ),
              _StatPill(
                label: 'Sent',
                value: '${c.effectiveSent}',
                color: AppColors.info,
              ),
              _StatPill(
                label: 'Delivered',
                value: '${c.effectiveDelivered}',
                color: AppColors.success,
              ),
              _StatPill(
                label: 'Failed',
                value: '${c.effectiveFailed}',
                color: c.effectiveFailed > 0
                    ? AppColors.danger
                    : AppColors.subtitle(context),
              ),
            ],
          ),

          // Dispatch Progress Bar
          if (c.effectiveTotal > 0) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progress',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.subtitle(context),
                  ),
                ),
                Text(
                  '${c.processedCount}/${c.effectiveTotal} (${(c.progressPercent * 100).round()}%)',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusStyle.fg,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: c.progressPercent,
                minHeight: 5,
                backgroundColor: AppColors.border(context),
                valueColor: AlwaysStoppedAnimation<Color>(statusStyle.fg),
              ),
            ),
          ],

          // Quick Actions
          if (hasActions) ...[
            const SizedBox(height: AppSpacing.sm),
            Divider(height: 1, color: AppColors.border(context)),
            const SizedBox(height: AppSpacing.xs),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (onLaunch != null)
                  TextButton.icon(
                    onPressed: onLaunch,
                    icon: const Icon(Icons.play_arrow_rounded, size: 18),
                    label: const Text('Launch'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.success700,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                if (onCancel != null)
                  TextButton.icon(
                    onPressed: onCancel,
                    icon: const Icon(Icons.cancel_outlined, size: 17),
                    label: const Text('Cancel'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.warning700,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                if (onDelete != null)
                  TextButton.icon(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline_rounded, size: 17),
                    label: const Text('Delete'),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.danger700,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  String _formatDate(String iso) {
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return iso;
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d $h:$min';
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              color: AppColors.subtitle(context),
            ),
          ),
        ],
      ),
    );
  }
}
