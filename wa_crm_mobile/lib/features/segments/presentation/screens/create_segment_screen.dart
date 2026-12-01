import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/segments/data/segments_repository.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CreateSegmentScreen extends ConsumerStatefulWidget {
  const CreateSegmentScreen({super.key});

  @override
  ConsumerState<CreateSegmentScreen> createState() =>
      _CreateSegmentScreenState();
}

class _CreateSegmentScreenState extends ConsumerState<CreateSegmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _ruleValueController = TextEditingController();

  String _type = 'dynamic'; // 'dynamic' or 'static'
  String _combinator = 'AND'; // 'AND' or 'OR'
  String _ruleField = 'tag'; // 'tag', 'full_name', 'email', 'phone', 'attributes.city'
  String _ruleOperator = 'equals'; // 'equals', 'not_equals', 'contains', 'exists'
  final Set<String> _selectedTagNames = {};
  final Set<String> _selectedContactIds = {};
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _ruleValueController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() != true || _submitting) return;

    if (_type == 'static' && _selectedContactIds.isEmpty) {
      showAppSnack(context, 'Select at least 1 contact for a static list', isError: true);
      return;
    }

    setState(() => _submitting = true);

    try {
      final repo = ref.read(segmentsRepositoryProvider);

      if (_type == 'dynamic') {
        final conditions = <Map<String, dynamic>>[];

        if (_ruleField == 'tag') {
          if (_ruleOperator == 'exists') {
            conditions.add({
              'field': 'tag',
              'operator': 'exists',
              'value': '',
            });
          } else if (_selectedTagNames.isNotEmpty) {
            for (final tagName in _selectedTagNames) {
              conditions.add({
                'field': 'tag',
                'operator': _ruleOperator,
                'value': tagName,
              });
            }
          }
        } else {
          final val = _ruleValueController.text.trim();
          if (_ruleOperator == 'exists' || val.isNotEmpty) {
            conditions.add({
              'field': _ruleField,
              'operator': _ruleOperator,
              'value': _ruleOperator == 'exists' ? '' : val,
            });
          }
        }

        if (conditions.isEmpty) {
          showAppSnack(context, 'Add at least one condition value', isError: true);
          setState(() => _submitting = false);
          return;
        }

        final filterRules = {
          'operator': _combinator,
          'conditions': conditions,
        };

        await repo.createSegment(
          name: _nameController.text.trim(),
          type: 'dynamic',
          description: _descController.text.trim().isEmpty
              ? null
              : _descController.text.trim(),
          filterRules: filterRules,
        );
      } else {
        final ids = _selectedContactIds
            .map((id) => int.tryParse(id) ?? id)
            .toList();
        await repo.createSegment(
          name: _nameController.text.trim(),
          type: 'static',
          description: _descController.text.trim().isEmpty
              ? null
              : _descController.text.trim(),
          contactIds: ids,
        );
      }

      await ref.read(segmentsControllerProvider.notifier).loadSegments();
      if (!mounted) return;
      showAppSnack(context, 'Segment created successfully');
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, 'Failed to create segment: $e', isError: true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactsState = ref.watch(contactsControllerProvider);
    final accent = AppColors.accent(context);

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(title: const Text('New Segment')),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'dynamic',
                    label: Text('Dynamic Rules'),
                    icon: Icon(Icons.filter_alt_outlined),
                  ),
                  ButtonSegment(
                    value: 'static',
                    label: Text('Static List'),
                    icon: Icon(Icons.people_outline),
                  ),
                ],
                selected: {_type},
                onSelectionChanged: (val) {
                  setState(() => _type = val.first);
                },
              ),
              const SizedBox(height: AppSpacing.xl),
              AppInput(
                controller: _nameController,
                label: 'List / Segment Name',
                hint: 'e.g. Diwali Campaign Audience',
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Segment name is required'
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              AppInput(
                controller: _descController,
                label: 'Description (Optional)',
                hint: 'Targeting description for campaigns',
              ),
              const SizedBox(height: AppSpacing.xl),

              if (_type == 'dynamic') ...[
                const Text(
                  'Rule Builder',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<String>(
                  initialValue: _combinator,
                  decoration: const InputDecoration(
                    labelText: 'Match Combinator',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'AND',
                      child: Text('ALL rules (AND)'),
                    ),
                    DropdownMenuItem(
                      value: 'OR',
                      child: Text('ANY rule (OR)'),
                    ),
                  ],
                  onChanged: (v) => setState(() => _combinator = v ?? 'AND'),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _ruleField,
                  decoration: const InputDecoration(
                    labelText: 'Field',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'tag', child: Text('Tag')),
                    DropdownMenuItem(value: 'full_name', child: Text('Full Name')),
                    DropdownMenuItem(value: 'email', child: Text('Email')),
                    DropdownMenuItem(value: 'phone', child: Text('Phone')),
                    DropdownMenuItem(
                      value: 'attributes.city',
                      child: Text('Attribute: City'),
                    ),
                  ],
                  onChanged: (v) => setState(() => _ruleField = v ?? 'tag'),
                ),
                const SizedBox(height: AppSpacing.md),
                DropdownButtonFormField<String>(
                  initialValue: _ruleOperator,
                  decoration: const InputDecoration(
                    labelText: 'Operator',
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'equals', child: Text('equals')),
                    DropdownMenuItem(
                      value: 'not_equals',
                      child: Text('does not equal'),
                    ),
                    DropdownMenuItem(value: 'contains', child: Text('contains')),
                    DropdownMenuItem(
                      value: 'exists',
                      child: Text('is not empty / has any'),
                    ),
                  ],
                  onChanged: (v) =>
                      setState(() => _ruleOperator = v ?? 'equals'),
                ),
                const SizedBox(height: AppSpacing.md),
                if (_ruleOperator != 'exists') ...[
                  if (_ruleField == 'tag' && contactsState.tags.isNotEmpty) ...[
                    const Text(
                      'Select Tags',
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: contactsState.tags.map((t) {
                        final selected = _selectedTagNames.contains(t.name);
                        return FilterChip(
                          label: Text(t.name),
                          selected: selected,
                          onSelected: (val) {
                            setState(() {
                              if (val) {
                                _selectedTagNames.add(t.name);
                              } else {
                                _selectedTagNames.remove(t.name);
                              }
                              if (_selectedTagNames.length > 1) {
                                _combinator = 'OR';
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ] else
                    AppInput(
                      controller: _ruleValueController,
                      label: 'Value',
                      hint: 'Enter match value',
                    ),
                ],
              ] else ...[
                const Text(
                  'Select Contacts',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${_selectedContactIds.length} of ${contactsState.contacts.length} loaded selected',
                  style: TextStyle(
                    fontSize: 13,
                    color: accent,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: contactsState.contacts.length,
                  itemBuilder: (ctx, idx) {
                    final c = contactsState.contacts[idx];
                    final isSelected = _selectedContactIds.contains(c.id);
                    return CheckboxListTile(
                      title: Text(c.displayName),
                      subtitle: Text(c.phone.isNotEmpty ? c.phone : 'No phone'),
                      value: isSelected,
                      onChanged: (val) {
                        setState(() {
                          if (val == true) {
                            _selectedContactIds.add(c.id);
                          } else {
                            _selectedContactIds.remove(c.id);
                          }
                        });
                      },
                    );
                  },
                ),
              ],
              const SizedBox(height: AppSpacing.xxl),
              AppButton(
                label: 'Create Segment',
                isLoading: _submitting,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
