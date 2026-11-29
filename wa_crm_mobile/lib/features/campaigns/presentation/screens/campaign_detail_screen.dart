import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CampaignDetailScreen extends ConsumerStatefulWidget {
  final int campaignId;

  const CampaignDetailScreen({super.key, required this.campaignId});

  @override
  ConsumerState<CampaignDetailScreen> createState() => _CampaignDetailScreenState();
}

class _CampaignDetailScreenState extends ConsumerState<CampaignDetailScreen> {
  Campaign? _campaign;
  CampaignStats? _stats;
  List<CampaignRecipient> _recipients = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCampaign();
  }

  Future<void> _loadCampaign() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final repo = ref.read(campaignsRepositoryProvider);
      final campaign = await repo.getCampaign(widget.campaignId);
      final stats = await repo.getStats(widget.campaignId);
      final recipients = await repo.getRecipients(widget.campaignId);

      if (!mounted) return;
      setState(() {
        _campaign = campaign;
        _stats = stats;
        _recipients = recipients;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Failed to load campaign: $e';
        _loading = false;
      });
    }
  }

  Future<void> _launch() async {
    final success = await ref
        .read(campaignsControllerProvider.notifier)
        .launchCampaign(widget.campaignId);
    if (success) _loadCampaign();
  }

  Future<void> _pause() async {
    final success = await ref
        .read(campaignsControllerProvider.notifier)
        .pauseCampaign(widget.campaignId);
    if (success) _loadCampaign();
  }

  Future<void> _cancel() async {
    final success = await ref
        .read(campaignsControllerProvider.notifier)
        .cancelCampaign(widget.campaignId);
    if (success) _loadCampaign();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: AppLoader()),
      );
    }

    if (_error != null || _campaign == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error ?? 'Campaign not found'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _loadCampaign, child: const Text('Retry')),
            ],
          ),
        ),
      );
    }

    final c = _campaign!;
    final stats = _stats ?? const CampaignStats();

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: Text(c.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: _loadCampaign,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status and Action Bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppBadge(
                  label: c.status.toUpperCase(),
                  color: c.status == 'completed'
                      ? AppColors.success
                      : c.status == 'sending'
                          ? AppColors.info
                          : AppColors.warning,
                ),
                Row(
                  children: [
                    if (c.status == 'draft' || c.status == 'scheduled' || c.status == 'paused')
                      FilledButton.icon(
                        onPressed: _launch,
                        icon: const Icon(Icons.play_arrow_rounded, size: 18),
                        label: const Text('Launch'),
                        style: FilledButton.styleFrom(backgroundColor: AppColors.primary500),
                      ),
                    if (c.status == 'sending') ...[
                      OutlinedButton.icon(
                        onPressed: _pause,
                        icon: const Icon(Icons.pause_rounded, size: 18),
                        label: const Text('Pause'),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: _cancel,
                        icon: const Icon(Icons.stop_rounded, size: 18, color: AppColors.danger),
                        label: const Text('Cancel', style: TextStyle(color: AppColors.danger)),
                      ),
                    ],
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // KPI Grid
            Row(
              children: [
                Expanded(child: _kpiCard('Total', stats.total, AppColors.info)),
                const SizedBox(width: 8),
                Expanded(child: _kpiCard('Sent', stats.sent, AppColors.primary500)),
                const SizedBox(width: 8),
                Expanded(child: _kpiCard('Delivered', stats.delivered, AppColors.secondary500)),
                const SizedBox(width: 8),
                Expanded(child: _kpiCard('Read', stats.read, AppColors.tick)),
                const SizedBox(width: 8),
                Expanded(child: _kpiCard('Failed', stats.failed, AppColors.danger)),
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            // Recipients Log Section
            const Text(
              'Recipients Delivery Log',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.sm),

            if (_recipients.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: Text('No recipient activity logged yet.')),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _recipients.length,
                separatorBuilder: (context, index) => const Divider(height: 1),
                itemBuilder: (ctx, idx) {
                  final r = _recipients[idx];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: AppAvatar(name: r.contactName ?? r.phone, id: r.id, radius: 18),
                    title: Text(r.contactName ?? r.phone, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(r.phone),
                    trailing: _recipientStatus(r.status),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _kpiCard(String label, int value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md, horizontal: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Text(
            '$value',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: color),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color),
          ),
        ],
      ),
    );
  }

  Widget _recipientStatus(String status) {
    switch (status.toLowerCase()) {
      case 'read':
        return const Icon(Icons.done_all_rounded, size: 16, color: AppColors.tick);
      case 'delivered':
        return const Icon(Icons.done_all_rounded, size: 16, color: AppColors.neutral);
      case 'sent':
        return const Icon(Icons.done_rounded, size: 16, color: AppColors.neutral);
      case 'failed':
        return const Icon(Icons.error_outline_rounded, size: 16, color: AppColors.danger);
      default:
        return const Icon(Icons.schedule_rounded, size: 16, color: AppColors.neutral);
    }
  }
}
