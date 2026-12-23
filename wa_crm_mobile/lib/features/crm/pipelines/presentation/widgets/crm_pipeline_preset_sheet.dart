import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/domain/models/crm_pipeline_preset.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Modal bottom sheet matching `Create a pipeline from an industry preset`.
class CrmPipelinePresetSheet extends StatefulWidget {
  final List<CrmPipelinePreset> presets;
  final Future<void> Function({
    required String industryKey,
    required String name,
    required bool isDefault,
  }) onCreate;

  const CrmPipelinePresetSheet({
    super.key,
    required this.presets,
    required this.onCreate,
  });

  @override
  State<CrmPipelinePresetSheet> createState() => _CrmPipelinePresetSheetState();
}

class _CrmPipelinePresetSheetState extends State<CrmPipelinePresetSheet> {
  final _nameCtrl = TextEditingController();
  late String _selectedKey;
  bool _isDefault = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final generic = widget.presets.where((p) => p.key == 'generic').firstOrNull;
    _selectedKey = generic?.key ??
        (widget.presets.isNotEmpty ? widget.presets.first.key : 'generic');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  CrmPipelinePreset? get _selectedPreset =>
      widget.presets.where((p) => p.key == _selectedKey).firstOrNull;

  Future<void> _submit() async {
    if (_saving) return;
    final preset = _selectedPreset;
    final name = _nameCtrl.text.trim().isNotEmpty
        ? _nameCtrl.text.trim()
        : (preset?.label ?? 'Sales pipeline');

    setState(() => _saving = true);
    try {
      await widget.onCreate(
        industryKey: _selectedKey,
        name: name,
        isDefault: _isDefault,
      );
      if (!mounted) return;
      showAppSnack(context, 'Pipeline created');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final preset = _selectedPreset;
    final accent = AppColors.accent(context);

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
                const Expanded(
                  child: Text(
                    'Create pipeline from preset',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                  ),
                ),
                IconButton(
                  tooltip: 'Close',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            if (widget.presets.isEmpty)
              const AppEmptyState(
                icon: Icons.alt_route_rounded,
                title: 'No presets available',
              )
            else ...[
              DropdownButtonFormField<String>(
                initialValue: _selectedKey,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Industry preset',
                  border: OutlineInputBorder(),
                ),
                items: widget.presets
                    .map(
                      (p) => DropdownMenuItem(
                        value: p.key,
                        child: Text(p.label, overflow: TextOverflow.ellipsis),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setState(() => _selectedKey = v);
                },
              ),
              if (preset != null) ...[
                const SizedBox(height: AppSpacing.md),
                AppCard(
                  margin: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (preset.description.isNotEmpty) ...[
                        Text(
                          preset.description,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppColors.subtitle(context),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                      Text(
                        'STAGES (${preset.stageNames.length})',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.subtitle(context),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: AppSpacing.xs,
                        runSpacing: AppSpacing.xs,
                        children: preset.stageNames
                            .map((s) => AppBadge(label: s))
                            .toList(),
                      ),
                      if (preset.fieldLabels.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'EXTRA FIELDS (${preset.fieldLabels.length})',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppColors.subtitle(context),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          preset.fieldLabels.join(' · '),
                          style: TextStyle(
                            fontSize: 12.5,
                            color: accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.md),
              AppInput(
                controller: _nameCtrl,
                label: 'Pipeline name (optional)',
                hint: preset?.label ?? 'Leave empty to use preset name',
              ),
              const SizedBox(height: AppSpacing.xs),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                value: _isDefault,
                title: const Text(
                  'Make this the default pipeline for new leads',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                ),
                onChanged: (v) => setState(() => _isDefault = v ?? false),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: 'Create pipeline',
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
          ],
        ),
      ),
    );
  }
}
