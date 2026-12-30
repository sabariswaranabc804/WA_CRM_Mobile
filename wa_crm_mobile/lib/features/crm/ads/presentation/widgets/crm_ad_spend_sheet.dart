import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// `Record ad spend` modal matching `/crm/ads` (`POST /api/v1/ads/campaigns/:id/spend`).
class CrmAdSpendSheet extends StatefulWidget {
  final List<CrmAdCampaign> campaigns;
  final Future<void> Function({
    required String campaignId,
    required String spendDate,
    required double spend,
    int? impressions,
  }) onSubmit;

  const CrmAdSpendSheet({
    super.key,
    required this.campaigns,
    required this.onSubmit,
  });

  @override
  State<CrmAdSpendSheet> createState() => _CrmAdSpendSheetState();
}

class _CrmAdSpendSheetState extends State<CrmAdSpendSheet> {
  final _spendCtrl = TextEditingController();
  final _impressionsCtrl = TextEditingController();
  String? _campaignId;
  DateTime _date = DateTime.now();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (widget.campaigns.isNotEmpty) {
      _campaignId = widget.campaigns.first.id;
    }
  }

  @override
  void dispose() {
    _spendCtrl.dispose();
    _impressionsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(now.year - 3),
      lastDate: now,
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (_campaignId == null || _campaignId!.isEmpty) {
      showAppSnack(context, 'Choose a campaign', isError: true);
      return;
    }
    final spend = double.tryParse(_spendCtrl.text.trim());
    if (spend == null || spend < 0) {
      showAppSnack(context, 'Enter a valid spend amount', isError: true);
      return;
    }
    final rawImp = _impressionsCtrl.text.trim();
    final impressions = rawImp.isEmpty ? null : int.tryParse(rawImp);
    if (rawImp.isNotEmpty && (impressions == null || impressions < 0)) {
      showAppSnack(context, 'Enter valid impressions', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        campaignId: _campaignId!,
        spendDate: CrmFormatters.toIsoDate(_date),
        spend: spend,
        impressions: impressions,
      );
      if (!mounted) return;
      showAppSnack(context, 'Ad spend recorded');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasCampaigns = widget.campaigns.isNotEmpty;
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
            const Text(
              'Record ad spend',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            if (!hasCampaigns)
              Text(
                'Create a campaign first — spend has to belong to one.',
                style: TextStyle(
                  fontSize: 13.5,
                  color: AppColors.subtitle(context),
                ),
              )
            else ...[
              DropdownButtonFormField<String>(
                initialValue: _campaignId,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Campaign *',
                  border: OutlineInputBorder(),
                ),
                items: widget.campaigns
                    .map(
                      (c) => DropdownMenuItem(
                        value: c.id,
                        child: Text(c.name, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _campaignId = v),
              ),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton.icon(
                icon: const Icon(Icons.calendar_today_outlined, size: 17),
                label: Text('Date: ${CrmFormatters.toIsoDate(_date)}'),
                onPressed: _pickDate,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInput(
                controller: _spendCtrl,
                label: 'Amount spent (₹) *',
                hint: '2500',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInput(
                controller: _impressionsCtrl,
                label: 'Impressions (optional)',
                hint: '18400',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Entering the same campaign and date again replaces that day\'s figure rather than adding to it.',
                style: TextStyle(
                  fontSize: 11.5,
                  color: AppColors.subtitle(context),
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Save spend',
              isLoading: _saving,
              onPressed: hasCampaigns ? _submit : null,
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
