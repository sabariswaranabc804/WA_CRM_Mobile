import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/campaigns/data/campaigns_repository.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/template_picker_sheet.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class CreateCampaignWizard extends ConsumerStatefulWidget {
  const CreateCampaignWizard({super.key});

  @override
  ConsumerState<CreateCampaignWizard> createState() => _CreateCampaignWizardState();
}

class _CreateCampaignWizardState extends ConsumerState<CreateCampaignWizard> {
  int _currentStep = 0;
  final _nameController = TextEditingController();

  Map<String, dynamic>? _selectedTemplate;
  int? _selectedSegmentId;
  String? _selectedSegmentName;
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickTemplate() async {
    final template = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const TemplatePickerSheet(),
    );

    if (template != null) {
      setState(() => _selectedTemplate = template);
    }
  }

  Future<void> _finishWizard({bool launchImmediately = false}) async {
    if (_nameController.text.trim().isEmpty) {
      showAppSnack(context, 'Please enter a campaign name', isError: true);
      return;
    }
    if (_selectedTemplate == null) {
      showAppSnack(context, 'Please select a WhatsApp template', isError: true);
      return;
    }
    if (_selectedSegmentId == null) {
      showAppSnack(context, 'Please select a target audience segment', isError: true);
      return;
    }

    setState(() => _submitting = true);

    try {
      final repo = ref.read(campaignsRepositoryProvider);
      final templateId = _selectedTemplate!['id'] as int? ?? 1;

      final campaign = await repo.createCampaign(
        CreateCampaignParams(
          name: _nameController.text.trim(),
          templateId: templateId,
          contactListId: _selectedSegmentId!,
        ),
      );

      if (launchImmediately) {
        await repo.launchCampaign(campaign.id);
      }

      ref.read(campaignsControllerProvider.notifier).loadCampaigns(refresh: true);
      if (!mounted) return;
      showAppSnack(context, launchImmediately ? 'Campaign launched!' : 'Campaign saved as draft');
      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, 'Failed to create campaign: $e', isError: true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final segmentsState = ref.watch(segmentsControllerProvider);

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      appBar: AppBar(
        title: const Text('New Campaign'),
      ),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 3) {
            setState(() => _currentStep += 1);
          } else {
            _finishWizard(launchImmediately: false);
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep -= 1);
          } else {
            Navigator.of(context).pop();
          }
        },
        steps: [
          // Step 1: Basic Info
          Step(
            title: const Text('Campaign Info'),
            isActive: _currentStep >= 0,
            content: Column(
              children: [
                AppInput(
                  controller: _nameController,
                  label: 'Campaign Name',
                  hint: 'e.g. Diwali Offer Announcement',
                  validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                ),
              ],
            ),
          ),

          // Step 2: Template
          Step(
            title: const Text('Template'),
            isActive: _currentStep >= 1,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_selectedTemplate != null)
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.primary50,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.primary200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.bookmark_rounded, color: AppColors.primary600),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            _selectedTemplate!['name']?.toString() ?? 'Selected Template',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        TextButton(onPressed: _pickTemplate, child: const Text('Change')),
                      ],
                    ),
                  )
                else
                  OutlinedButton.icon(
                    onPressed: _pickTemplate,
                    icon: const Icon(Icons.bookmark_border_rounded),
                    label: const Text('Choose Pre-Approved Template'),
                  ),
              ],
            ),
          ),

          // Step 3: Audience
          Step(
            title: const Text('Audience'),
            isActive: _currentStep >= 2,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (segmentsState.segments.isEmpty)
                  const Text('No audience segments found. Please create a segment first.')
                else
                  DropdownButtonFormField<int>(
                    value: _selectedSegmentId,
                    decoration: const InputDecoration(
                      labelText: 'Select Audience Segment',
                      border: OutlineInputBorder(),
                    ),
                    items: segmentsState.segments.map((s) {
                      return DropdownMenuItem(
                        value: s.id,
                        child: Text('${s.name} (${s.recipientCount} contacts)'),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedSegmentId = val;
                        _selectedSegmentName = segmentsState.segments
                            .firstWhere((s) => s.id == val)
                            .name;
                      });
                    },
                  ),
              ],
            ),
          ),

          // Step 4: Review & Send
          Step(
            title: const Text('Review & Launch'),
            isActive: _currentStep >= 3,
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Campaign Name'),
                  subtitle: Text(_nameController.text.trim()),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Template'),
                  subtitle: Text(_selectedTemplate?['name']?.toString() ?? 'None'),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Target Audience'),
                  subtitle: Text(_selectedSegmentName ?? 'None'),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _submitting ? null : () => _finishWizard(launchImmediately: false),
                        child: const Text('Save as Draft'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: AppColors.primary500),
                        onPressed: _submitting ? null : () => _finishWizard(launchImmediately: true),
                        child: const Text('Launch Now'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
