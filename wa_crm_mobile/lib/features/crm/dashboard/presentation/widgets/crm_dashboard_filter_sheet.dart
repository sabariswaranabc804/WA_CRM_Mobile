import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/shared/crm_formatters.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class DashboardFilterSelection {
  final CrmPeriod period;
  final String? pipelineId;
  final String? ownerId;

  const DashboardFilterSelection({
    required this.period,
    required this.pipelineId,
    required this.ownerId,
  });
}

/// Modal bottom sheet with Period, Pipeline, and Owner filters + Reset & Apply.
class CrmDashboardFilterSheet extends StatefulWidget {
  final CrmPeriod initialPeriod;
  final String? initialPipelineId;
  final String? initialOwnerId;
  final List<CrmPipeline> pipelines;
  final List<CrmLeadOwnerOption> owners;

  const CrmDashboardFilterSheet({
    super.key,
    required this.initialPeriod,
    required this.initialPipelineId,
    required this.initialOwnerId,
    required this.pipelines,
    required this.owners,
  });

  @override
  State<CrmDashboardFilterSheet> createState() =>
      _CrmDashboardFilterSheetState();
}

class _CrmDashboardFilterSheetState extends State<CrmDashboardFilterSheet> {
  late CrmPeriod _period;
  String? _pipelineId;
  String? _ownerId;

  @override
  void initState() {
    super.initState();
    _period = widget.initialPeriod;
    _pipelineId = widget.initialPipelineId;
    _ownerId = widget.initialOwnerId;
  }

  String _pipelineLabel(String? id) {
    if (id == null || id.isEmpty) return 'Default pipeline';
    final match = widget.pipelines.where((p) => p.id == id);
    return match.isNotEmpty ? match.first.name : 'Pipeline #$id';
  }

  String _ownerLabel(String? id) {
    if (id == null || id.isEmpty) return 'All owners';
    if (id == 'me') return 'Me';
    if (id == 'unassigned') return 'Unassigned';
    final match = widget.owners.where((o) => o.id == id);
    return match.isNotEmpty ? match.first.name : 'Owner #$id';
  }

  Future<void> _pickPeriod() async {
    final picked = await showAppSelectSheet<CrmPeriod>(
      context,
      title: 'Select period',
      selectedValue: _period,
      options: CrmPeriod.values
          .map((p) => AppSelectOption<CrmPeriod>(value: p, label: p.label))
          .toList(),
    );
    if (picked != null && mounted) {
      setState(() => _period = picked);
    }
  }

  Future<void> _pickPipeline() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Select pipeline',
      selectedValue: _pipelineId ?? '__default__',
      options: [
        const AppSelectOption(
          value: '__default__',
          label: 'Default pipeline',
          icon: Icons.view_kanban_outlined,
        ),
        ...widget.pipelines.map(
          (p) => AppSelectOption(value: p.id, label: p.name),
        ),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _pipelineId = picked == '__default__' ? null : picked);
    }
  }

  Future<void> _pickOwner() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Select owner',
      selectedValue: _ownerId ?? '__all__',
      options: [
        const AppSelectOption(
          value: '__all__',
          label: 'All owners',
          icon: Icons.groups_outlined,
        ),
        const AppSelectOption(
          value: 'me',
          label: 'Me',
          icon: Icons.person_outline_rounded,
        ),
        const AppSelectOption(
          value: 'unassigned',
          label: 'Unassigned',
          icon: Icons.person_off_outlined,
        ),
        ...widget.owners.map(
          (o) => AppSelectOption(value: o.id, label: o.name),
        ),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _ownerId = picked == '__all__' ? null : picked);
    }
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Dashboard Filters',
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
            _FilterTile(
              icon: Icons.date_range_rounded,
              label: 'Period',
              value: _period.label,
              isActive: _period != CrmPeriod.thisMonth,
              onTap: _pickPeriod,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              icon: Icons.view_kanban_outlined,
              label: 'Pipeline',
              value: _pipelineLabel(_pipelineId),
              isActive: _pipelineId != null,
              onTap: _pickPipeline,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              icon: Icons.person_outline_rounded,
              label: 'Owner',
              value: _ownerLabel(_ownerId),
              isActive: _ownerId != null,
              onTap: _pickOwner,
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          _period = CrmPeriod.thisMonth;
                          _pipelineId = null;
                          _ownerId = null;
                        });
                      },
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
                      onPressed: () {
                        Navigator.of(context).pop(
                          DashboardFilterSelection(
                            period: _period,
                            pipelineId: _pipelineId,
                            ownerId: _ownerId,
                          ),
                        );
                      },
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

class _FilterTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final accent = AppColors.accent(context);
    final subtitleColor = AppColors.subtitle(context);
    return AppCard(
      margin: EdgeInsets.zero,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: isActive ? accent : subtitleColor),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: subtitleColor),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: isActive ? accent : null,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: subtitleColor),
        ],
      ),
    );
  }
}
