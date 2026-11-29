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
  ConsumerState<CreateSegmentScreen> createState() => _CreateSegmentScreenState();
}

class _CreateSegmentScreenState extends ConsumerState<CreateSegmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  String _type = 'dynamic'; // 'dynamic' or 'static'
  int? _selectedTagId;
  String _selectedStatus = 'active';
  final Set<int> _selectedContactIds = {};
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() != true || _submitting) return;

    setState(() => _submitting = true);

    try {
      final repo = ref.read(segmentsRepositoryProvider);

      if (_type == 'dynamic') {
        final conditions = <Map<String, dynamic>>[];
        if (_selectedTagId != null) {
          conditions.add({
            'field': 'tag',
            'operator': 'equals',
            'value': _selectedTagId,
          });
        }
        if (_selectedStatus.isNotEmpty) {
          conditions.add({
            'field': 'status',
            'operator': 'equals',
            'value': _selectedStatus,
          });
        }

        final filterRules = {
          'operator': 'AND',
          'conditions': conditions,
        };

        await repo.createSegment(
          name: _nameController.text.trim(),
          type: 'dynamic',
          description: _descController.text.trim().isEmpty ? null : _descController.text.trim(),
          filterRules: filterRules,
        );
      } else {
        await repo.createSegment(
          name: _nameController.text.trim(),
          type: 'static',
          description: _descController.text.trim().isEmpty ? null : _descController.text.trim(),
          contactIds: _selectedContactIds.toList(),
        );
      }

      ref.read(segmentsControllerProvider.notifier).loadSegments();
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

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('Create Segment'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Segment Type Selector
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'dynamic',
                    label: Text('Dynamic Rules'),
                    icon: Icon(Icons.filter_alt_outlined),
                  ),
                  ButtonSegment(
                    value: 'static',
                    label: Text('Static Selection'),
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
                label: 'Segment Name',
                hint: 'e.g. VIP Customers Coimbatore',
                validator: (v) => v == null || v.trim().isEmpty ? 'Segment name is required' : null,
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
                  'Dynamic Filter Rules',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Contacts will be matched automatically as they are added or updated in the CRM.',
                  style: TextStyle(fontSize: 13, color: AppColors.subtitle(context)),
                ),
                const SizedBox(height: AppSpacing.md),

                // Tag Filter
                if (contactsState.tags.isNotEmpty) ...[
                  const Text('Match Tag', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<int?>(
                    value: _selectedTagId,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: [
                      const DropdownMenuItem(value: null, child: Text('Any Tag')),
                      ...contactsState.tags.map(
                        (t) => DropdownMenuItem(value: t.id, child: Text(t.name)),
                      ),
                    ],
                    onChanged: (val) => setState(() => _selectedTagId = val),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],

                // Status Filter
                const Text('Contact Status', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'active', child: Text('Active Only')),
                    DropdownMenuItem(value: 'all', child: Text('All (Active & Inactive)')),
                  ],
                  onChanged: (val) => setState(() => _selectedStatus = val ?? 'active'),
                ),
              ] else ...[
                const Text(
                  'Select Contacts',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '${_selectedContactIds.length} contacts selected',
                  style: TextStyle(fontSize: 13, color: AppColors.primary500, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: AppSpacing.md),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: contactsState.contacts.length,
                  itemBuilder: (ctx, idx) {
                    final c = contactsState.contacts[idx];
                    final isSelected = _selectedContactIds.contains(c.id);
                    return CheckboxListTile(
                      title: Text(c.displayName),
                      subtitle: Text(c.phone),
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
