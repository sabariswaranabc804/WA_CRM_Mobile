import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class AdsConversationsFilterSelection {
  final String leadStatus;
  final String campaignId;

  const AdsConversationsFilterSelection({
    required this.leadStatus,
    required this.campaignId,
  });
}

const kAdsOutcomeOptions = <(String, String)>[
  ('all', 'Any outcome'),
  ('open', 'Lead open'),
  ('won', 'Lead won'),
  ('lost', 'Lead lost'),
  ('none', 'No lead created'),
];

/// Modal Bottom Sheet for Ads → Conversations (`Lead status` + `Campaign`).
class CrmAdsConversationsFilterSheet extends StatefulWidget {
  final String initialLeadStatus;
  final String initialCampaignId;
  final List<CrmAdCampaign> campaigns;

  const CrmAdsConversationsFilterSheet({
    super.key,
    required this.initialLeadStatus,
    required this.initialCampaignId,
    required this.campaigns,
  });

  @override
  State<CrmAdsConversationsFilterSheet> createState() =>
      _CrmAdsConversationsFilterSheetState();
}

class _CrmAdsConversationsFilterSheetState
    extends State<CrmAdsConversationsFilterSheet> {
  late String _leadStatus;
  late String _campaignId;

  @override
  void initState() {
    super.initState();
    _leadStatus = widget.initialLeadStatus;
    _campaignId = widget.initialCampaignId;
  }

  String _outcomeLabel() {
    final match = kAdsOutcomeOptions.where((o) => o.$1 == _leadStatus);
    return match.isNotEmpty ? match.first.$2 : 'Any outcome';
  }

  String _campaignLabel() {
    if (_campaignId == 'all') return 'All campaigns';
    final match = widget.campaigns.where((c) => c.id == _campaignId);
    return match.isNotEmpty ? match.first.name : 'All campaigns';
  }

  Future<void> _pickOutcome() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Lead outcome',
      selectedValue: _leadStatus,
      options: kAdsOutcomeOptions
          .map((o) => AppSelectOption(value: o.$1, label: o.$2))
          .toList(),
    );
    if (picked != null && mounted) setState(() => _leadStatus = picked);
  }

  Future<void> _pickCampaign() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by campaign',
      selectedValue: _campaignId,
      options: [
        const AppSelectOption(
          value: 'all',
          label: 'All campaigns',
          icon: Icons.all_inclusive_rounded,
        ),
        ...widget.campaigns.map(
          (c) => AppSelectOption(value: c.id, label: c.name),
        ),
      ],
    );
    if (picked != null && mounted) setState(() => _campaignId = picked);
  }

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSheetGrabber(),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Filter Conversations',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            _AdsFilterTile(
              label: 'Lead status',
              value: _outcomeLabel(),
              icon: Icons.flag_outlined,
              onTap: _pickOutcome,
            ),
            const SizedBox(height: AppSpacing.sm),
            _AdsFilterTile(
              label: 'Campaign',
              value: _campaignLabel(),
              icon: Icons.campaign_outlined,
              onTap: _pickCampaign,
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => setState(() {
                        _leadStatus = 'all';
                        _campaignId = 'all';
                      }),
                      child: const Text('Reset'),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: accent),
                      onPressed: () => Navigator.of(context).pop(
                        AdsConversationsFilterSelection(
                          leadStatus: _leadStatus,
                          campaignId: _campaignId,
                        ),
                      ),
                      child: const Text('Apply'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AdsFilterTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _AdsFilterTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: AppColors.subtitle(context), size: 20),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.subtitle(context),
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
