import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class LeadsFilterSelection {
  final String? source;
  final String? ownerId;
  final String sort;

  const LeadsFilterSelection({
    required this.source,
    required this.ownerId,
    required this.sort,
  });
}

/// Modal bottom sheet with multi-field filters (Source, Owner, Sort) + Reset & Apply.
class CrmLeadsFilterSheet extends StatefulWidget {
  final String? initialSource;
  final String? initialOwnerId;
  final String initialSort;
  final List<String> availableSources;
  final List<CrmLeadOwnerOption> availableOwners;
  final List<(String key, String label)> sortOptions;

  const CrmLeadsFilterSheet({
    super.key,
    required this.initialSource,
    required this.initialOwnerId,
    required this.initialSort,
    required this.availableSources,
    required this.availableOwners,
    required this.sortOptions,
  });

  @override
  State<CrmLeadsFilterSheet> createState() => _CrmLeadsFilterSheetState();
}

class _CrmLeadsFilterSheetState extends State<CrmLeadsFilterSheet> {
  String? _source;
  String? _ownerId;
  late String _sort;

  @override
  void initState() {
    super.initState();
    _source = widget.initialSource;
    _ownerId = widget.initialOwnerId;
    _sort = widget.initialSort;
  }

  String _formatLabel(String key) {
    final cleaned = key.replaceAll('_', ' ').trim();
    if (cleaned.isEmpty) return key;
    return cleaned[0].toUpperCase() + cleaned.substring(1);
  }

  String _ownerLabel(String? ownerId) {
    if (ownerId == null || ownerId.isEmpty) return 'All owners';
    if (ownerId == 'me') return 'Me';
    if (ownerId == 'unassigned') return 'Unassigned';
    final match = widget.availableOwners.where((o) => o.id == ownerId);
    if (match.isNotEmpty) return match.first.name;
    return 'Owner #$ownerId';
  }

  String _sortLabel(String sort) {
    final match = widget.sortOptions.where((s) => s.$1 == sort);
    return match.isNotEmpty ? match.first.$2 : sort;
  }

  Future<void> _pickSource() async {
    final options = [
      const AppSelectOption<String>(
        value: '__all__',
        label: 'All sources',
        icon: Icons.all_inclusive_rounded,
      ),
      ...widget.availableSources.map(
        (src) => AppSelectOption<String>(
          value: src,
          label: _formatLabel(src),
        ),
      ),
    ];
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by source',
      selectedValue: _source ?? '__all__',
      options: options,
    );
    if (picked != null && mounted) {
      setState(() => _source = picked == '__all__' ? null : picked);
    }
  }

  Future<void> _pickOwner() async {
    final options = <AppSelectOption<String>>[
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
      ...widget.availableOwners.map(
        (o) => AppSelectOption<String>(
          value: o.id,
          label: o.name,
        ),
      ),
    ];
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by owner',
      selectedValue: _ownerId ?? '__all__',
      options: options,
    );
    if (picked != null && mounted) {
      setState(() => _ownerId = picked == '__all__' ? null : picked);
    }
  }

  Future<void> _pickSort() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Sort leads',
      selectedValue: _sort,
      options: widget.sortOptions
          .map((s) => AppSelectOption<String>(value: s.$1, label: s.$2))
          .toList(),
    );
    if (picked != null && mounted) {
      setState(() => _sort = picked);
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
                  'Filter & Sort',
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
            _FilterRowTile(
              icon: Icons.hub_outlined,
              label: 'Source',
              value: _source == null ? 'All sources' : _formatLabel(_source!),
              isActive: _source != null,
              onTap: _pickSource,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterRowTile(
              icon: Icons.person_outline_rounded,
              label: 'Owner',
              value: _ownerLabel(_ownerId),
              isActive: _ownerId != null,
              onTap: _pickOwner,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterRowTile(
              icon: Icons.sort_rounded,
              label: 'Sort by',
              value: _sortLabel(_sort),
              isActive: _sort != 'created_at',
              onTap: _pickSort,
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
                          _source = null;
                          _ownerId = null;
                          _sort = 'created_at';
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
                          LeadsFilterSelection(
                            source: _source,
                            ownerId: _ownerId,
                            sort: _sort,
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

class _FilterRowTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterRowTile({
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
          Icon(
            icon,
            size: 20,
            color: isActive ? accent : subtitleColor,
          ),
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
