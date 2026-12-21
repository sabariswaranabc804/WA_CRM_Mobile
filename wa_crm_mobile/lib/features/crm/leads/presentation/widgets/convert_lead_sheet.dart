import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_params.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/crm_leads_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class ConvertLeadSheet extends ConsumerStatefulWidget {
  final CrmLead lead;

  const ConvertLeadSheet({super.key, required this.lead});

  @override
  ConsumerState<ConvertLeadSheet> createState() => _ConvertLeadSheetState();
}

class _ConvertLeadSheetState extends ConsumerState<ConvertLeadSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _valueController;

  List<CrmPipeline> _pipelines = const [];
  String? _selectedPipelineId;
  String? _selectedStageId;
  DateTime? _expectedClose;
  bool _loading = true;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(
      text: (widget.lead.company?.trim().isNotEmpty == true)
          ? widget.lead.company!.trim()
          : widget.lead.name,
    );
    _valueController = TextEditingController(
      text: (widget.lead.estimatedValuePaise != null &&
              widget.lead.estimatedValuePaise! > 0)
          ? (widget.lead.estimatedValuePaise! / 100).toStringAsFixed(0)
          : '',
    );
    Future.microtask(_loadPipelines);
  }

  Future<void> _loadPipelines() async {
    try {
      final list =
          await ref.read(crmLeadsControllerProvider.notifier).fetchPipelines();
      if (!mounted) return;
      final defaultPipeline = list.isEmpty
          ? null
          : list.firstWhere((p) => p.isDefault, orElse: () => list.first);
      setState(() {
        _pipelines = list;
        _selectedPipelineId = defaultPipeline?.id;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  CrmPipeline? get _activePipeline {
    for (final p in _pipelines) {
      if (p.id == _selectedPipelineId) return p;
    }
    return null;
  }

  Future<void> _pickCloseDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _expectedClose ?? now.add(const Duration(days: 14)),
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) setState(() => _expectedClose = picked);
  }

  Future<void> _submit() async {
    if (_submitting || _selectedPipelineId == null) return;
    final rawVal = _valueController.text.trim();
    int valuePaise = 0;
    if (rawVal.isNotEmpty) {
      final parsed = double.tryParse(rawVal);
      if (parsed == null || parsed < 0) {
        showAppSnack(context, 'Enter a valid deal value', isError: true);
        return;
      }
      valuePaise = (parsed * 100).round();
    }

    final params = ConvertCrmLeadParams(
      pipelineId: _selectedPipelineId!,
      stageId: _selectedStageId,
      title: _titleController.text.trim(),
      valuePaise: valuePaise,
      expectedCloseDate: _expectedClose == null
          ? null
          : '${_expectedClose!.year.toString().padLeft(4, '0')}-${_expectedClose!.month.toString().padLeft(2, '0')}-${_expectedClose!.day.toString().padLeft(2, '0')}',
    );

    setState(() => _submitting = true);
    try {
      final dealId = await ref
          .read(crmLeadsControllerProvider.notifier)
          .convertLead(widget.lead.id, params);
      if (!mounted) return;
      showAppSnack(context, 'Lead converted to deal');
      Navigator.of(context).pop(dealId ?? '');
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final openStages = (_activePipeline?.stages ?? const [])
        .where((s) => s.stageType.toLowerCase() == 'open')
        .toList();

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
              'Convert ${widget.lead.reference ?? widget.lead.name} to a deal',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              'Creates contact ${widget.lead.name} if it does not exist yet, and opens a deal.',
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.subtitle(context),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (_loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: AppLoader(),
              )
            else ...[
              AppInput(controller: _titleController, label: 'Deal title'),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                initialValue: _selectedPipelineId,
                decoration: const InputDecoration(
                  labelText: 'Pipeline',
                  border: OutlineInputBorder(),
                ),
                items: _pipelines
                    .map(
                      (p) => DropdownMenuItem(value: p.id, child: Text(p.name)),
                    )
                    .toList(),
                onChanged: (v) {
                  setState(() {
                    _selectedPipelineId = v;
                    _selectedStageId = null;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.md),
              DropdownButtonFormField<String>(
                initialValue: _selectedStageId ?? '',
                decoration: const InputDecoration(
                  labelText: 'Starting stage',
                  border: OutlineInputBorder(),
                ),
                items: [
                  const DropdownMenuItem(value: '', child: Text('First stage')),
                  ...openStages.map(
                    (s) => DropdownMenuItem(value: s.id, child: Text(s.name)),
                  ),
                ],
                onChanged: (v) =>
                    setState(() => _selectedStageId = (v == '') ? null : v),
              ),
              const SizedBox(height: AppSpacing.md),
              AppInput(
                controller: _valueController,
                label: 'Deal value (₹)',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              OutlinedButton.icon(
                icon: const Icon(Icons.event_outlined, size: 18),
                label: Text(
                  _expectedClose == null
                      ? 'Expected close date (optional)'
                      : 'Close: ${_expectedClose!.day}/${_expectedClose!.month}/${_expectedClose!.year}',
                ),
                onPressed: _pickCloseDate,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: 'Convert to deal',
                isLoading: _submitting,
                onPressed: _submit,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
