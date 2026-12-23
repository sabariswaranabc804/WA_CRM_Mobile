import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_params.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Exact 5-field modal matching `New ad campaign` in ADS_MODULE_REPORT.md.
class CrmAdCampaignFormSheet extends StatefulWidget {
  final Future<void> Function(CreateAdCampaignParams params) onSubmit;

  const CrmAdCampaignFormSheet({super.key, required this.onSubmit});

  @override
  State<CrmAdCampaignFormSheet> createState() => _CrmAdCampaignFormSheetState();
}

class _CrmAdCampaignFormSheetState extends State<CrmAdCampaignFormSheet> {
  final _nameCtrl = TextEditingController();
  final _metaIdCtrl = TextEditingController();
  final _adIdsCtrl = TextEditingController();
  String _platform = 'meta';
  String _status = 'active';
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _metaIdCtrl.dispose();
    _adIdsCtrl.dispose();
    super.dispose();
  }

  List<String> _parseAdIds(String raw) {
    return raw
        .split(RegExp(r'[\s,;]+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      showAppSnack(context, 'Campaign name is required', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        CreateAdCampaignParams(
          name: name,
          platform: _platform,
          status: _status,
          metaCampaignId: _metaIdCtrl.text.trim().isEmpty
              ? null
              : _metaIdCtrl.text.trim(),
          adIds: _parseAdIds(_adIdsCtrl.text),
        ),
      );
      if (!mounted) return;
      showAppSnack(context, 'Campaign created');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppSheetGrabber(),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'New ad campaign',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
                IconButton(
                  tooltip: 'Close',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(
              controller: _nameCtrl,
              label: 'Campaign name *',
              hint: 'Home Loan Campaign',
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _platform,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Platform',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'meta',
                        child: Text(
                          'Meta (Facebook / Instagram)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      DropdownMenuItem(value: 'google', child: Text('Google')),
                      DropdownMenuItem(value: 'tiktok', child: Text('TikTok')),
                      DropdownMenuItem(value: 'other', child: Text('Other')),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _platform = v);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _status,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'active', child: Text('Active')),
                      DropdownMenuItem(value: 'paused', child: Text('Paused')),
                      DropdownMenuItem(
                        value: 'archived',
                        child: Text('Archived'),
                      ),
                    ],
                    onChanged: (v) {
                      if (v != null) setState(() => _status = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(
              controller: _metaIdCtrl,
              label: 'Meta campaign ID (optional)',
              hint: '23851234567890123',
            ),
            const SizedBox(height: 4),
            Text(
              'Only needed for the Ads API sync later. Leave blank for now.',
              style: TextStyle(
                fontSize: 11.5,
                color: AppColors.subtitle(context),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(
              controller: _adIdsCtrl,
              label: 'Ad IDs',
              hint: '120210000000000000\n120210000000000001',
              maxLines: 3,
            ),
            const SizedBox(height: 4),
            Text(
              'One per line, or comma-separated. Matched against the ad ID WhatsApp sends with every click.',
              style: TextStyle(
                fontSize: 11.5,
                color: AppColors.subtitle(context),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Create campaign',
              isLoading: _saving,
              onPressed: _submit,
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.subtitle(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
