import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class TasksFilterSelection {
  final String? type;
  final String? ownerId;

  const TasksFilterSelection({
    required this.type,
    required this.ownerId,
  });
}

class CallsFilterSelection {
  final String kind;
  final String? direction;

  const CallsFilterSelection({
    required this.kind,
    required this.direction,
  });
}

const kCrmTaskTypeOptions = <(String, String)>[
  ('follow_up', 'Follow-up'),
  ('call', 'Call'),
  ('meeting', 'Meeting'),
  ('demo', 'Demo'),
  ('site_visit', 'Site visit'),
  ('document', 'Document'),
  ('other', 'Other'),
];

/// Modal Bottom Sheet for Tasks filters (`All types` + `All owners`).
class CrmTasksFilterSheet extends StatefulWidget {
  final String? initialType;
  final String? initialOwnerId;
  final List<CrmLeadOwnerOption> owners;

  const CrmTasksFilterSheet({
    super.key,
    required this.initialType,
    required this.initialOwnerId,
    required this.owners,
  });

  @override
  State<CrmTasksFilterSheet> createState() => _CrmTasksFilterSheetState();
}

class _CrmTasksFilterSheetState extends State<CrmTasksFilterSheet> {
  String? _type;
  String? _ownerId;

  @override
  void initState() {
    super.initState();
    _type = widget.initialType;
    _ownerId = widget.initialOwnerId;
  }

  String _typeLabel() {
    if (_type == null || _type!.isEmpty) return 'All types';
    final match = kCrmTaskTypeOptions.where((t) => t.$1 == _type);
    return match.isNotEmpty ? match.first.$2 : _type!;
  }

  String _ownerLabel() {
    if (_ownerId == null || _ownerId!.isEmpty) return 'All owners';
    if (_ownerId == 'me') return 'Me';
    if (_ownerId == 'unassigned') return 'Unassigned';
    final match = widget.owners.where((o) => o.id == _ownerId);
    return match.isNotEmpty ? match.first.name : 'Owner #$_ownerId';
  }

  Future<void> _pickType() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Filter by task type',
      selectedValue: _type ?? '__all__',
      options: [
        const AppSelectOption(
          value: '__all__',
          label: 'All types',
          icon: Icons.all_inclusive_rounded,
        ),
        ...kCrmTaskTypeOptions.map(
          (t) => AppSelectOption(value: t.$1, label: t.$2),
        ),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _type = picked == '__all__' ? null : picked);
    }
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
            const Text(
              'Filter Tasks',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            _FilterTile(
              label: 'Task type',
              value: _typeLabel(),
              icon: Icons.category_outlined,
              onTap: _pickType,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              label: 'Owner',
              value: _ownerLabel(),
              icon: Icons.person_outline_rounded,
              onTap: _pickOwner,
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => setState(() {
                        _type = null;
                        _ownerId = null;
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
                        TasksFilterSelection(type: _type, ownerId: _ownerId),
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

/// Modal Bottom Sheet for Calls filters (`Call source` + `Direction`).
class CrmCallsFilterSheet extends StatefulWidget {
  final String initialKind;
  final String? initialDirection;

  const CrmCallsFilterSheet({
    super.key,
    required this.initialKind,
    required this.initialDirection,
  });

  @override
  State<CrmCallsFilterSheet> createState() => _CrmCallsFilterSheetState();
}

class _CrmCallsFilterSheetState extends State<CrmCallsFilterSheet> {
  late String _kind;
  String? _direction;

  @override
  void initState() {
    super.initState();
    _kind = widget.initialKind;
    _direction = widget.initialDirection;
  }

  String _kindLabel() {
    return switch (_kind) {
      'whatsapp' => 'WhatsApp calls',
      'logged' => 'Logged calls',
      _ => 'All calls',
    };
  }

  String _directionLabel() {
    return switch (_direction) {
      'inbound' => 'Inbound',
      'outbound' => 'Outbound',
      _ => 'Both directions',
    };
  }

  Future<void> _pickKind() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Call source',
      selectedValue: _kind,
      options: const [
        AppSelectOption(value: 'all', label: 'All calls'),
        AppSelectOption(value: 'whatsapp', label: 'WhatsApp calls'),
        AppSelectOption(value: 'logged', label: 'Logged calls'),
      ],
    );
    if (picked != null && mounted) setState(() => _kind = picked);
  }

  Future<void> _pickDirection() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Direction',
      selectedValue: _direction ?? '__all__',
      options: const [
        AppSelectOption(value: '__all__', label: 'Both directions'),
        AppSelectOption(value: 'inbound', label: 'Inbound'),
        AppSelectOption(value: 'outbound', label: 'Outbound'),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _direction = picked == '__all__' ? null : picked);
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
            const Text(
              'Filter Calls',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            _FilterTile(
              label: 'Call source',
              value: _kindLabel(),
              icon: Icons.call_outlined,
              onTap: _pickKind,
            ),
            const SizedBox(height: AppSpacing.sm),
            _FilterTile(
              label: 'Direction',
              value: _directionLabel(),
              icon: Icons.swap_vert_rounded,
              onTap: _pickDirection,
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => setState(() {
                        _kind = 'all';
                        _direction = null;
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
                        CallsFilterSelection(
                          kind: _kind,
                          direction: _direction,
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
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _FilterTile({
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
