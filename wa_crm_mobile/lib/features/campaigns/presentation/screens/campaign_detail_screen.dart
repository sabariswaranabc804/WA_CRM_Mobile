import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaign_detail_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CampaignDetailScreen extends ConsumerStatefulWidget {
  final Campaign campaign;

  const CampaignDetailScreen({super.key, required this.campaign});

  @override
  ConsumerState<CampaignDetailScreen> createState() =>
      _CampaignDetailScreenState();
}

class _CampaignDetailScreenState extends ConsumerState<CampaignDetailScreen> {
  static const _recipientStatusOptions = <FilterOption>[
    FilterOption(name: 'All', value: 'all'),
    FilterOption(name: 'Pending', value: 'pending'),
    FilterOption(name: 'Queued', value: 'queued'),
    FilterOption(name: 'Sent', value: 'sent'),
    FilterOption(name: 'Delivered', value: 'delivered'),
    FilterOption(name: 'Read', value: 'read'),
    FilterOption(name: 'Failed', value: 'failed'),
  ];

  final TextEditingController _searchController = TextEditingController();

  CampaignDetailState get _detailState =>
      ref.read(campaignDetailControllerProvider(widget.campaign));
  CampaignDetailController get _controller =>
      ref.read(campaignDetailControllerProvider(widget.campaign).notifier);

  bool get _isLoading => _detailState.isLoading;
  bool get _isLoadingRecipients => _detailState.isLoadingRecipients;
  bool get _isLoadingMoreRecipients => _detailState.isLoadingMoreRecipients;
  bool get _hasMoreRecipients => _detailState.hasMoreRecipients;
  bool get _isActing => _detailState.isActing;
  String get _recipientStatus => _detailState.recipientStatus ?? 'all';
  String get _recipientSearch => _detailState.searchQuery;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAll() async {
    try {
      await _controller.loadAll();
    } catch (e) {
      if (!mounted) return;
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Failed to refresh campaign details',
        isError: true,
      );
    }
  }

  Future<void> _loadRecipients({
    bool reset = true,
    bool silent = false,
  }) async {
    try {
      await _controller.loadRecipients(reset: reset, silent: silent);
    } catch (e) {
      if (!mounted || silent) return;
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Failed to load recipients',
        isError: true,
      );
    }
  }

  Future<void> _runAction(
    Future<void> Function(CampaignsRepository repo) action,
    String successMessage, {
    bool popAfter = false,
  }) async {
    try {
      await _controller.runAction(action, reloadAfter: !popAfter);
      if (!mounted) return;
      showAppSnack(context, successMessage);
      if (popAfter) {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (!mounted) return;
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Action failed',
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailState =
        ref.watch(campaignDetailControllerProvider(widget.campaign));
    final c = detailState.campaign;
    final stats = detailState.stats;
    final total = stats?.effectiveTotal ?? c.effectiveTotal;
    final sent = stats?.effectiveSent ?? c.effectiveSent;
    final delivered = stats?.effectiveDelivered ?? c.effectiveDelivered;
    final read = stats?.effectiveRead ?? 0;
    final failed = stats?.effectiveFailed ?? c.effectiveFailed;
    final processed = (sent + delivered + read + failed).clamp(0, total);
    final progress = total > 0 ? (processed / total).clamp(0.0, 1.0) : 0.0;
    final statusStyle = AppColors.statusColor(c.status);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final visibleRecipients = detailState.visibleRecipients;

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              c.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            Row(
              children: [
                Text(
                  c.channel.toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.subtitle(context),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (c.isLive) ...[
                  const SizedBox(width: 8),
                  Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: AppColors.warning,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Live polling (5s)',
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.warning700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Sync campaign',
            icon: const Icon(Icons.sync_rounded),
            onPressed: _isActing ? null : _loadAll,
          ),
          if (c.canLaunch)
            PermissionGate(
              permission: 'campaign.launch',
              child: IconButton(
                tooltip: 'Launch campaign',
                icon: Icon(Icons.play_arrow_rounded, color: AppColors.success700),
                onPressed: _isActing
                    ? null
                    : () async {
                        final ok = await showConfirmDialog(
                          context,
                          title: 'Launch Campaign?',
                          message: 'Queue "${c.name}" for immediate sending?',
                          confirmLabel: 'Launch Now',
                        );
                        if (ok) {
                          _runAction(
                            (repo) => repo.launchCampaign(c.id),
                            'Campaign queued for delivery',
                          );
                        }
                      },
              ),
            ),
          if (c.isSending)
            PermissionGate(
              permission: 'campaign.edit',
              child: IconButton(
                tooltip: 'Pause campaign',
                icon: Icon(Icons.pause_rounded, color: AppColors.warning700),
                onPressed: _isActing
                    ? null
                    : () => _runAction(
                          (repo) => repo.pauseCampaign(c.id),
                          'Campaign paused',
                        ),
              ),
            ),
          if (c.canCancel)
            PermissionGate(
              permission: 'campaign.edit',
              child: IconButton(
                tooltip: 'Cancel campaign',
                icon: Icon(Icons.cancel_outlined, color: AppColors.danger700),
                onPressed: _isActing
                    ? null
                    : () async {
                        final ok = await showConfirmDialog(
                          context,
                          title: 'Cancel Campaign?',
                          message: 'Stop pending deliveries for "${c.name}"?',
                          confirmLabel: 'Cancel Campaign',
                          destructive: true,
                        );
                        if (ok) {
                          _runAction(
                            (repo) => repo.cancelCampaign(c.id),
                            'Campaign cancelled',
                          );
                        }
                      },
              ),
            ),
          if (c.canDelete)
            PermissionGate(
              permission: 'campaign.delete',
              child: IconButton(
                tooltip: 'Delete draft',
                icon: Icon(Icons.delete_outline_rounded, color: AppColors.danger700),
                onPressed: _isActing
                    ? null
                    : () async {
                        final ok = await showConfirmDialog(
                          context,
                          title: 'Delete Draft Campaign?',
                          message: 'Delete "${c.name}" permanently?',
                          confirmLabel: 'Delete',
                          destructive: true,
                        );
                        if (ok) {
                          _runAction(
                            (repo) => repo.deleteCampaign(c.id),
                            'Campaign deleted',
                            popAfter: true,
                          );
                        }
                      },
              ),
            ),
        ],
      ),
      body: _isLoading
          ? const AppLoader()
          : RefreshIndicator(
              onRefresh: _loadAll,
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  // KPI Cards Grid
                  Row(
                    children: [
                      _MetricTile(
                        label: 'Audience',
                        value: '$total',
                        color: AppColors.info,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _MetricTile(
                        label: 'Sent',
                        value: '$sent',
                        color: AppColors.primary700,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _MetricTile(
                        label: 'Delivered',
                        value: '$delivered',
                        color: AppColors.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      _MetricTile(
                        label: 'Read',
                        value: '$read',
                        color: AppColors.accent(context),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      _MetricTile(
                        label: 'Failed',
                        value: '$failed',
                        color: AppColors.danger,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: AppColors.surface(context),
                            borderRadius: BorderRadius.circular(AppRadius.lg),
                            border: Border.all(color: AppColors.border(context)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppBadge.status(c.status),
                              const SizedBox(height: 6),
                              Text(
                                'Status',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppColors.subtitle(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Dispatch Progress
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    margin: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Dispatch Progress',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              '$processed / $total (${(progress * 100).round()}%)',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: statusStyle.fg,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 8,
                            backgroundColor: AppColors.border(context),
                            valueColor:
                                AlwaysStoppedAnimation<Color>(statusStyle.fg),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Campaign Info Card
                  const SizedBox(height: AppSpacing.md),
                  AppCard(
                    margin: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Campaign Details',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _InfoRow('Channel', c.channel.toUpperCase()),
                        if (_detailState.senderAccount != null)
                          _InfoRow(
                            'Sender Account',
                            _detailState.senderAccount!.displayPhone.isNotEmpty
                                ? '${_detailState.senderAccount!.displayLabel} (${_detailState.senderAccount!.displayPhone})'
                                : _detailState.senderAccount!.displayLabel,
                          )
                        else if (c.channelAccountId != null)
                          _InfoRow('Sender Account', '#${c.channelAccountId}'),
                        if (_detailState.template != null &&
                            _detailState.template!.name.isNotEmpty)
                          _InfoRow('Template', _detailState.template!.name)
                        else if (c.templateId != null)
                          _InfoRow('Template', '#${c.templateId}'),
                        if (c.contactListId != null)
                          _InfoRow('Segment / List', '#${c.contactListId}'),
                        if (c.createdAt != null)
                          _InfoRow('Created', _formatTimestamp(c.createdAt!)),
                        if (c.scheduledAt != null)
                          _InfoRow('Scheduled', _formatTimestamp(c.scheduledAt!)),
                        if (c.startedAt != null)
                          _InfoRow('Started', _formatTimestamp(c.startedAt!)),
                        if (c.completedAt != null)
                          _InfoRow('Completed', _formatTimestamp(c.completedAt!)),
                      ],
                    ),
                  ),

                  // Recipient Log Breakdown
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Recipient Log',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${visibleRecipients.length} shown',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.subtitle(context),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Recipient Search Input
                  Container(
                    height: 42,
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.gray800 : AppColors.slate100,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search_rounded,
                          size: 18,
                          color: AppColors.subtitle(context),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (v) =>
                                _controller.setSearchQuery(v),
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? Colors.white : AppColors.slate900,
                            ),
                            decoration: InputDecoration(
                              hintText: 'Filter by name, phone, or error...',
                              hintStyle: TextStyle(
                                fontSize: 13.5,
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
                        if (_recipientSearch.isNotEmpty)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              _controller.setSearchQuery('');
                            },
                            child: Icon(
                              Icons.close_rounded,
                              size: 17,
                              color: AppColors.subtitle(context),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppSpacing.sm),
                  AppFilterBar(
                    options: _recipientStatusOptions,
                    selected: _recipientStatus,
                    onSelected: (status) {
                      _controller.setRecipientStatus(status);
                      _loadRecipients(reset: true);
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  if (_isLoadingRecipients)
                    const Padding(
                      padding: EdgeInsets.all(AppSpacing.xl),
                      child: AppLoader(),
                    )
                  else if (visibleRecipients.isEmpty)
                    AppCard(
                      margin: EdgeInsets.zero,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.xl,
                        ),
                        child: Center(
                          child: Text(
                            'No recipients match the current filter.',
                            style: TextStyle(color: AppColors.subtitle(context)),
                          ),
                        ),
                      ),
                    )
                  else ...[
                    ...visibleRecipients.map((r) => _RecipientTile(recipient: r)),
                    if (_hasMoreRecipients)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.sm),
                        child: AppButton(
                          label: _isLoadingMoreRecipients
                              ? 'Loading...'
                              : 'Load More Recipients',
                          variant: AppButtonVariant.outline,
                          onPressed: _isLoadingMoreRecipients
                              ? null
                              : () => _loadRecipients(reset: false),
                        ),
                      ),
                  ],
                ],
              ),
            ),
    );
  }

  String _formatTimestamp(String iso) {
    final dt = DateTime.tryParse(iso)?.toLocal();
    if (dt == null) return iso;
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '${dt.year}-$m-$d $h:$min';
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface(context),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.border(context)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                color: AppColors.subtitle(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.subtitle(context),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipientTile extends StatelessWidget {
  final CampaignRecipient recipient;

  const _RecipientTile({required this.recipient});

  @override
  Widget build(BuildContext context) {
    final r = recipient;
    final hasError = r.errorMessage != null && r.errorMessage!.isNotEmpty;

    return AppCard(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.avatarColors(context, r.id).bg,
                child: Text(
                  r.displayName.isNotEmpty
                      ? r.displayName[0].toUpperCase()
                      : '?',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.avatarColors(context, r.id).fg,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                    if (r.displayTarget.isNotEmpty)
                      Text(
                        r.displayTarget,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.subtitle(context),
                        ),
                      ),
                  ],
                ),
              ),
              AppBadge.status(r.status),
            ],
          ),
          if (hasError) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: AppColors.danger50,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                border: Border.all(color: AppColors.danger200),
              ),
              child: Text(
                r.errorMessage!,
                style: TextStyle(
                  fontSize: 11.5,
                  color: AppColors.danger700,
                ),
              ),
            ),
          ] else if (r.messageId != null && r.messageId!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Msg ID: ${r.messageId}',
              style: TextStyle(
                fontSize: 11,
                color: AppColors.subtitle(context),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
