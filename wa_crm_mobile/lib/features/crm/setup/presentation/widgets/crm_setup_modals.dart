import 'package:flutter/material.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Exact `New assignment rule` / `Edit rule` modal matching web `/settings/crm`.
/// Fields: Rule name, Applies to (pipeline), Conditions builder, Strategy (5 options), Assign between (target_user_ids).
class CrmRuleFormSheet extends StatefulWidget {
  final CrmAssignmentRule? rule;
  final int nextPriority;
  final List<CrmPipeline> pipelines;
  final List<CrmLeadOwnerOption> owners;
  final Future<void> Function(Map<String, dynamic> payload) onSubmit;

  const CrmRuleFormSheet({
    super.key,
    this.rule,
    required this.nextPriority,
    required this.pipelines,
    required this.owners,
    required this.onSubmit,
  });

  @override
  State<CrmRuleFormSheet> createState() => _CrmRuleFormSheetState();
}

class _CrmRuleFormSheetState extends State<CrmRuleFormSheet> {
  late final TextEditingController _nameCtrl;
  String? _pipelineId;
  late String _strategy;
  late List<Map<String, dynamic>> _conditions;
  late Set<int> _selectedUserIds;
  bool _saving = false;

  bool get isEditing => widget.rule != null;

  static const _strategies = <(String, String)>[
    ('sticky_owner', 'Sticky owner'),
    ('round_robin', 'Round robin'),
    ('load_balanced', 'Load balanced'),
    ('specific_user', 'Specific user'),
    ('team_manager', 'Team manager'),
  ];

  static const _conditionFields = <(String, String)>[
    ('source', 'Source'),
    ('channel', 'Channel'),
    ('priority', 'Priority'),
    ('value_paise', 'Value'),
    ('contact_tag', 'Contact tag'),
    ('attributes.locality', 'Attribute: locality'),
    ('attributes.course', 'Attribute: course'),
    ('attributes.product', 'Attribute: product'),
  ];

  static const _conditionOps = <(String, String)>[
    ('equals', 'equals'),
    ('not_equals', 'does not equal'),
    ('contains', 'contains'),
    ('not_contains', 'does not contain'),
    ('greater_than', 'is greater than'),
    ('less_than', 'is less than'),
    ('exists', 'exists'),
    ('not_exists', 'does not exist'),
    ('has_tag', 'has tag'),
    ('not_has_tag', 'does not have tag'),
    ('has_call_permission', 'can be called'),
    ('not_has_call_permission', 'cannot be called'),
    ('within_call_hours', 'is within call hours'),
  ];

  static const _unaryOps = {
    'exists',
    'not_exists',
    'has_call_permission',
    'not_has_call_permission',
    'within_call_hours',
  };

  @override
  void initState() {
    super.initState();
    final r = widget.rule;
    _nameCtrl = TextEditingController(text: r?.name ?? '');
    _pipelineId = r?.pipelineId;
    _strategy = (r != null && _strategies.any((s) => s.$1 == r.strategy))
        ? r.strategy
        : 'round_robin';
    _conditions = r == null
        ? []
        : r.conditions.map((c) => Map<String, dynamic>.from(c)).toList();
    _selectedUserIds = {...(r?.targetUserIds ?? const <int>[])};
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  void _addCondition() {
    setState(() {
      _conditions.add({'field': 'source', 'op': 'equals', 'value': ''});
    });
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      showAppSnack(context, 'Rule name is required', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit({
        'name': name,
        'pipeline_id': (_pipelineId == null || _pipelineId!.isEmpty)
            ? null
            : (int.tryParse(_pipelineId!) ?? _pipelineId),
        'conditions': _conditions,
        'strategy': _strategy,
        'target_user_ids': _selectedUserIds.toList(),
        'target_team_id': widget.rule?.targetTeamId,
        'is_active': widget.rule?.isActive ?? true,
        'priority': widget.rule?.priority ?? widget.nextPriority,
      });
      if (!mounted) return;
      showAppSnack(context, isEditing ? 'Rule updated' : 'Rule created');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final subtitleColor = AppColors.subtitle(context);
    final validPipeline = widget.pipelines.any((p) => p.id == _pipelineId)
        ? _pipelineId
        : null;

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
            Text(
              isEditing ? 'Edit rule' : 'New assignment rule',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(
              controller: _nameCtrl,
              label: 'Rule name *',
              hint: 'High-value WhatsApp leads',
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: validPipeline,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Applies to',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('Every pipeline'),
                ),
                ...widget.pipelines.map(
                  (p) => DropdownMenuItem(value: p.id, child: Text(p.name)),
                ),
              ],
              onChanged: (v) => setState(() => _pipelineId = v),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Conditions',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: subtitleColor,
                  ),
                ),
                TextButton.icon(
                  onPressed: _addCondition,
                  icon: const Icon(Icons.add_rounded, size: 16),
                  label: const Text('Add condition'),
                ),
              ],
            ),
            if (_conditions.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Text(
                  'No conditions — this rule catches every new lead. Keep it last in the list.',
                  style: TextStyle(fontSize: 12, color: subtitleColor),
                ),
              )
            else
              ...List.generate(_conditions.length, (i) {
                final cond = _conditions[i];
                final fieldVal = cond['field']?.toString() ?? 'source';
                final validField = _conditionFields.any((f) => f.$1 == fieldVal)
                    ? fieldVal
                    : 'source';
                final opVal = cond['op']?.toString() ?? 'equals';
                final validOp =
                    _conditionOps.any((o) => o.$1 == opVal) ? opVal : 'equals';
                final needsValue = !_unaryOps.contains(validOp);

                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: AppCard(
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: validField,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Field',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                                items: _conditionFields
                                    .map(
                                      (f) => DropdownMenuItem(
                                        value: f.$1,
                                        child: Text(
                                          f.$2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null) {
                                    setState(
                                      () => _conditions[i]['field'] = v,
                                    );
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: validOp,
                                isExpanded: true,
                                decoration: const InputDecoration(
                                  labelText: 'Operator',
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                                items: _conditionOps
                                    .map(
                                      (o) => DropdownMenuItem(
                                        value: o.$1,
                                        child: Text(
                                          o.$2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    )
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null) {
                                    setState(() => _conditions[i]['op'] = v);
                                  }
                                },
                              ),
                            ),
                            IconButton(
                              tooltip: 'Remove condition',
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(
                                Icons.close_rounded,
                                color: AppColors.danger,
                                size: 18,
                              ),
                              onPressed: () =>
                                  setState(() => _conditions.removeAt(i)),
                            ),
                          ],
                        ),
                        if (needsValue) ...[
                          const SizedBox(height: AppSpacing.xs),
                          TextFormField(
                            initialValue: cond['value']?.toString() ?? '',
                            decoration: const InputDecoration(
                              labelText: 'Value',
                              hintText: 'value',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            onChanged: (v) => _conditions[i]['value'] = v,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _strategy,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Strategy',
                border: OutlineInputBorder(),
              ),
              items: _strategies
                  .map((s) => DropdownMenuItem(value: s.$1, child: Text(s.$2)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _strategy = v);
              },
            ),
            if (widget.owners.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                'Assign between',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: subtitleColor,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: widget.owners.map((o) {
                  final uid = int.tryParse(o.id);
                  if (uid == null) return const SizedBox.shrink();
                  return FilterChip(
                    label: Text(o.name),
                    selected: _selectedUserIds.contains(uid),
                    onSelected: (v) => setState(() {
                      if (v) {
                        _selectedUserIds.add(uid);
                      } else {
                        _selectedUserIds.remove(uid);
                      }
                    }),
                  );
                }).toList(),
              ),
              const SizedBox(height: 4),
              Text(
                'Only active staff can be picked — an invited-but-not-joined user would swallow leads silently.',
                style: TextStyle(fontSize: 11.5, color: subtitleColor),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Save rule',
              isLoading: _saving,
              onPressed: _submit,
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel', style: TextStyle(color: subtitleColor)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Exact `New team` / `Edit team` modal matching web `/settings/crm`.
/// Fields: Team name, Manager, Members (multi-select pills).
class CrmTeamFormSheet extends StatefulWidget {
  final CrmTeamItem? team;
  final List<CrmLeadOwnerOption> owners;
  final Future<void> Function({
    required String name,
    int? managerUserId,
    required List<String> memberIds,
  }) onSubmit;

  const CrmTeamFormSheet({
    super.key,
    this.team,
    required this.owners,
    required this.onSubmit,
  });

  @override
  State<CrmTeamFormSheet> createState() => _CrmTeamFormSheetState();
}

class _CrmTeamFormSheetState extends State<CrmTeamFormSheet> {
  late final TextEditingController _nameCtrl;
  String? _managerId;
  late Set<String> _memberIds;
  bool _saving = false;

  bool get isEditing => widget.team != null;

  @override
  void initState() {
    super.initState();
    final t = widget.team;
    _nameCtrl = TextEditingController(text: t?.name ?? '');
    _managerId = t?.managerUserId;
    if (_managerId == null && t?.managerName != null) {
      _managerId = widget.owners
          .where((o) => o.name == t!.managerName)
          .firstOrNull
          ?.id;
    }
    _memberIds = {...(t?.memberIds ?? const <String>[])};
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      showAppSnack(context, 'Team name is required', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      await widget.onSubmit(
        name: name,
        managerUserId: _managerId != null ? int.tryParse(_managerId!) : null,
        memberIds: _memberIds.toList(),
      );
      if (!mounted) return;
      showAppSnack(context, isEditing ? 'Team updated' : 'Team created');
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final subtitleColor = AppColors.subtitle(context);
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
            Text(
              isEditing ? 'Edit team' : 'New team',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            AppInput(
              controller: _nameCtrl,
              label: 'Team name *',
              hint: 'Whitefield branch',
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: widget.owners.any((o) => o.id == _managerId)
                  ? _managerId
                  : null,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Manager',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('No manager')),
                ...widget.owners.map(
                  (o) => DropdownMenuItem(value: o.id, child: Text(o.name)),
                ),
              ],
              onChanged: (v) => setState(() => _managerId = v),
            ),
            if (widget.owners.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                'Members',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: subtitleColor,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: AppSpacing.xs,
                runSpacing: AppSpacing.xs,
                children: widget.owners.map((o) {
                  return FilterChip(
                    label: Text(o.name),
                    selected: _memberIds.contains(o.id),
                    onSelected: (v) => setState(() {
                      if (v) {
                        _memberIds.add(o.id);
                      } else {
                        _memberIds.remove(o.id);
                      }
                    }),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: 'Save team',
              isLoading: _saving,
              onPressed: _submit,
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel', style: TextStyle(color: subtitleColor)),
            ),
          ],
        ),
      ),
    );
  }
}
