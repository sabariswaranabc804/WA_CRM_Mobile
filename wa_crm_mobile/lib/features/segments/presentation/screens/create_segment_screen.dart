import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/create_segment_controller.dart';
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

  CreateSegmentState get _state => ref.read(createSegmentControllerProvider);
  CreateSegmentController get _controller =>
      ref.read(createSegmentControllerProvider.notifier);

  String get _type => _state.type;
  String get _combinator => _state.combinator;
  String get _ruleField => _state.ruleField;
  String get _ruleOperator => _state.ruleOperator;
  Set<String> get _selectedTagNames => _state.selectedTagNames;
  Set<String> get _selectedContactIds => _state.selectedContactIds;
  bool get _submitting => _state.isSubmitting;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _ruleValueController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() != true) return;
    final ok = await _controller.submit(
      name: _nameController.text,
      description: _descController.text,
      ruleValue: _ruleValueController.text,
    );
    if (!mounted) return;
    if (ok) {
      showAppSnack(context, 'Segment created successfully');
      Navigator.of(context).pop();
    } else if (_state.errorMessage != null) {
      showAppSnack(context, _state.errorMessage!, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(createSegmentControllerProvider);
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
                  _controller.setType(val.first);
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
                  onChanged: (v) => _controller.setCombinator(v ?? 'AND'),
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
                  onChanged: (v) => _controller.setRuleField(v ?? 'tag'),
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
                      _controller.setRuleOperator(v ?? 'equals'),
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
                          onSelected: (val) =>
                              _controller.toggleTag(t.name, val),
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
                      onChanged: (val) =>
                          _controller.toggleContact(c.id, val ?? false),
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
