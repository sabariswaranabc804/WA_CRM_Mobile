import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class DealsFilterSelection {
  final String status;
  final String? ownerId;
  final String? source;
  final String? priority;

  const DealsFilterSelection({
    required this.status,
    required this.ownerId,
    required this.source,
    required this.priority,
  });
}

/// Modal bottom sheet with Status, Owner, Source, and Priority filters + Reset & Apply.
class CrmDealsFilterSheet extends StatefulWidget {
  final String initialStatus;
  final String? initialOwnerId;
  final String? initialSource;
  final String? initialPriority;
  final List<CrmLeadOwnerOption> owners;

  const CrmDealsFilterSheet({
    super.key,
    required this.initialStatus,
    required this.initialOwnerId,
    required this.initialSource,
    required this.initialPriority,
    required this.owners,
  });

  @override
  State<CrmDealsFilterSheet> createState() => _CrmDealsFilterSheetState();
}

class _CrmDealsFilterSheetState extends State<CrmDealsFilterSheet> {
  late String _status;
  String? _ownerId;
  String? _source;
  String? _priority;

  static const _statuses = <(String, String)>[
    ('open', 'Open'),
    ('won', 'Won'),
    ('lost', 'Lost'),
    ('all', 'All statuses'),
  ];

  static const _sources = <(String, String)>[
    ('whatsapp_inbound', 'WhatsApp'),
    ('whatsapp_flow', 'WhatsApp form'),
    ('chatbot', 'Chatbot'),
    ('campaign_reply', 'Campaign reply'),
    ('manual', 'Manual'),
    ('import', 'Import'),
    ('api', 'API'),
    ('automation', 'Automation'),
    ('crm_lead', 'Converted lead'),
  ];

  static const _priorities = <(String, String)>[
    ('high', 'High'),
    ('medium', 'Medium'),
    ('low', 'Low'),
  ];

  @override
  void initState() {
    super.initState();
    _status = widget.initialStatus;
    _ownerId = widget.initialOwnerId;
    _source = widget.initialSource;
    _priority = widget.initialPriority;
  }

  String _labelOf(List<(String, String)> items, String? key, String fallback) {
    if (key == null || key.isEmpty) return fallback;
    final m = items.where((e) => e.$1 == key);
    return m.isNotEmpty ? m.first.$2 : key;
  }

  String _ownerLabel(String? id) {
    if (id == null || id.isEmpty) return 'All owners';
    if (id == 'me') return 'Assigned to me';
    if (id == 'unassigned') return 'Unassigned';
    final m = widget.owners.where((o) => o.id == id);
    return m.isNotEmpty ? m.first.name : 'Owner #$id';
  }

  Future<void> _pickStatus() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by status',
      selectedValue: _status,
      options: _statuses
          .map((e) => AppSelectOption(value: e.$1, label: e.$2))
          .toList(),
    );
    if (picked != null && mounted) setState(() => _status = picked);
  }

  Future<void> _pickOwner() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by owner',
      selectedValue: _ownerId ?? '__all__',
      options: [
        const AppSelectOption(
          value: '__all__',
          label: 'All owners',
          icon: Icons.groups_outlined,
        ),
        const AppSelectOption(
          value: 'me',
          label: 'Assigned to me',
          icon: Icons.person_outline_rounded,
        ),
        const AppSelectOption(
          value: 'unassigned',
          label: 'Unassigned',
          icon: Icons.person_off_outlined,
        ),
        ...widget.owners.map((o) => AppSelectOption(value: o.id, label: o.name)),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _ownerId = picked == '__all__' ? null : picked);
    }
  }

  Future<void> _pickSource() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by source',
      selectedValue: _source ?? '__all__',
      options: [
        const AppSelectOption(value: '__all__', label: 'All sources'),
        ..._sources.map((e) => AppSelectOption(value: e.$1, label: e.$2)),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _source = picked == '__all__' ? null : picked);
    }
  }

  Future<void> _pickPriority() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by priority',
      selectedValue: _priority ?? '__all__',
      options: [
        const AppSelectOption(value: '__all__', label: 'Any priority'),
        ..._priorities.map((e) => AppSelectOption(value: e.$1, label: e.$2)),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _priority = picked == '__all__' ? null : picked);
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
                  'Filter Deals',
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
              icon: Icons.flag_outlined,
              label: 'Status',
              value: _labelOf(_statuses, _status, 'Open'),
              isActive: _status != 'open',
              onTap: _pickStatus,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              icon: Icons.person_outline_rounded,
              label: 'Owner',
              value: _ownerLabel(_ownerId),
              isActive: _ownerId != null,
              onTap: _pickOwner,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              icon: Icons.hub_outlined,
              label: 'Source',
              value: _labelOf(_sources, _source, 'All sources'),
              isActive: _source != null,
              onTap: _pickSource,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              icon: Icons.priority_high_rounded,
              label: 'Priority',
              value: _labelOf(_priorities, _priority, 'Any priority'),
              isActive: _priority != null,
              onTap: _pickPriority,
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => setState(() {
                        _status = 'open';
                        _ownerId = null;
                        _source = null;
                        _priority = null;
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
                        DealsFilterSelection(
                          status: _status,
                          ownerId: _ownerId,
                          source: _source,
                          priority: _priority,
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
