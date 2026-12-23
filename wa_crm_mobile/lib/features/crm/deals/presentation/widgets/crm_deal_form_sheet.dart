import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/formatters.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_params.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Create / Edit Deal bottom sheet matching `CRM_DEALS_MODULE_REPORT.md`
/// including dynamic Finance & Insurance Details when a finance pipeline is selected.
class CrmDealFormSheet extends ConsumerStatefulWidget {
  final CrmDeal? deal;
  final List<CrmPipeline> pipelines;
  final String? initialPipelineId;
  final List<CrmLeadOwnerOption> owners;
  final Future<void> Function(CreateCrmDealParams params)? onCreate;
  final Future<void> Function(UpdateCrmDealParams params)? onUpdate;

  const CrmDealFormSheet({
    super.key,
    this.deal,
    required this.pipelines,
    this.initialPipelineId,
    required this.owners,
    this.onCreate,
    this.onUpdate,
  });

  @override
  ConsumerState<CrmDealFormSheet> createState() => _CrmDealFormSheetState();
}

class _CrmDealFormSheetState extends ConsumerState<CrmDealFormSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _emailCtrl;
  late final PhoneController _phoneCtrl;
  late final TextEditingController _titleCtrl;
  late final TextEditingController _valueCtrl;
  late final TextEditingController _amountCtrl;
  late final TextEditingController _tenureCtrl;

  String? _contactId;
  String? _contactLabel;
  late String _pipelineId;
  String? _stageId;
  late String _priority;
  late String _source;
  String? _ownerId;
  DateTime? _expectedCloseDate;
  String? _product;
  String? _employmentType;
  bool _saving = false;

  bool get isEditing => widget.deal != null;

  static const _priorities = <(String, String)>[
    ('low', 'Low'),
    ('medium', 'Medium'),
    ('high', 'High'),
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
  ];

  static const _products = <String>[
    'Home loan',
    'Personal loan',
    'Business loan',
    'Life insurance',
    'Health insurance',
    'Investment',
  ];

  static const _employmentTypes = <String>[
    'Salaried',
    'Self-employed',
    'Business owner',
  ];

  CrmPipeline? get _selectedPipeline {
    final hits = widget.pipelines.where((p) => p.id == _pipelineId);
    return hits.isNotEmpty
        ? hits.first
        : (widget.pipelines.isNotEmpty ? widget.pipelines.first : null);
  }

  @override
  void initState() {
    super.initState();
    final d = widget.deal;
    _nameCtrl = TextEditingController(text: d?.contactName ?? '');
    _emailCtrl = TextEditingController(text: d?.contactEmail ?? '');
    _phoneCtrl = PhoneController(initialValue: _parsePhone(d?.contactPhone ?? ''));
    _titleCtrl = TextEditingController(text: d?.title ?? '');
    _valueCtrl = TextEditingController(
      text: d != null && d.valuePaise > 0
          ? (d.valuePaise / 100).toStringAsFixed(0)
          : '',
    );
    final attrs = d?.attributes ?? const {};
    _product = attrs['product']?.toString();
    _amountCtrl = TextEditingController(text: attrs['amount']?.toString() ?? '');
    _tenureCtrl = TextEditingController(text: attrs['tenure']?.toString() ?? '');
    _employmentType = attrs['employment_type']?.toString();

    _pipelineId = d?.pipelineId ??
        widget.initialPipelineId ??
        (widget.pipelines.isNotEmpty ? widget.pipelines.first.id : '');
    _stageId = d?.stageId;
    _priority = d?.priority ?? 'medium';
    _source = d?.source != null && _sources.any((s) => s.$1 == d!.source)
        ? d!.source!
        : 'manual';
    _ownerId = d?.ownerId;
    _expectedCloseDate = d?.expectedCloseDate != null
        ? DateTime.tryParse(d!.expectedCloseDate!)
        : null;
  }

  PhoneNumber _parsePhone(String raw) {
    final t = raw.trim();
    if (t.isEmpty || t.contains('*')) {
      return const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    }
    try {
      return PhoneNumber.parse(t.startsWith('+') ? t : '+$t');
    } catch (_) {
      return const PhoneNumber(isoCode: IsoCode.IN, nsn: '');
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _titleCtrl.dispose();
    _valueCtrl.dispose();
    _amountCtrl.dispose();
    _tenureCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickContact() async {
    try {
      final paged = await ref
          .read(contactsRepositoryProvider)
          .listContacts(const ListContactsParams(limit: 50, offset: 0));
      if (!mounted) return;
      final picked = await showAppSelectSheet<Contact?>(
        context,
        title: 'Link existing contact',
        selectedValue: null,
        options: [
          const AppSelectOption(
            value: null,
            label: 'None (enter details manually)',
            icon: Icons.person_add_outlined,
          ),
          ...paged.contacts.map(
            (c) => AppSelectOption<Contact?>(
              value: c,
              label: c.displayName,
              subtitle: c.phone,
            ),
          ),
        ],
      );
      if (!mounted) return;
      setState(() {
        if (picked == null) {
          _contactId = null;
          _contactLabel = null;
        } else {
          _contactId = picked.id;
          _contactLabel = '${picked.displayName} (${picked.phone})';
          if (_nameCtrl.text.trim().isEmpty) {
            _nameCtrl.text = picked.displayName;
          }
          if (picked.phone.trim().isNotEmpty) {
            _phoneCtrl.value = _parsePhone(picked.phone);
          }
          if (_emailCtrl.text.trim().isEmpty &&
              (picked.email?.isNotEmpty ?? false)) {
            _emailCtrl.text = picked.email!;
          }
        }
      });
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _pickOwner() async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Assign owner',
      selectedValue: _ownerId ?? '__auto__',
      options: [
        const AppSelectOption(
          value: '__auto__',
          label: 'Unassigned — let rules decide',
          icon: Icons.auto_awesome_outlined,
        ),
        ...widget.owners.map((o) => AppSelectOption(value: o.id, label: o.name)),
      ],
    );
    if (picked != null && mounted) {
      setState(() => _ownerId = picked == '__auto__' ? null : picked);
    }
  }

  Future<void> _pickCloseDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _expectedCloseDate ?? now.add(const Duration(days: 14)),
      firstDate: now.subtract(const Duration(days: 30)),
      lastDate: DateTime(now.year + 5),
    );
    if (date != null && mounted) setState(() => _expectedCloseDate = date);
  }

  Future<void> _submit() async {
    if (_saving) return;
    final title = _titleCtrl.text.trim();
    if (title.isEmpty && _nameCtrl.text.trim().isEmpty) {
      showAppSnack(context, 'Enter a deal title or contact name', isError: true);
      return;
    }
    if (_pipelineId.isEmpty) {
      showAppSnack(context, 'Please select a pipeline', isError: true);
      return;
    }

    int valuePaise = 0;
    final rawVal = _valueCtrl.text.trim();
    if (rawVal.isNotEmpty) {
      final parsed = double.tryParse(rawVal);
      if (parsed == null || parsed < 0) {
        showAppSnack(context, 'Enter a valid deal value', isError: true);
        return;
      }
      valuePaise = (parsed * 100).round();
    }

    final attrs = <String, dynamic>{};
    if (_selectedPipeline?.isFinance == true) {
      if (_product != null && _product!.isNotEmpty) attrs['product'] = _product;
      if (_amountCtrl.text.trim().isNotEmpty) {
        attrs['amount'] = num.tryParse(_amountCtrl.text.trim()) ??
            _amountCtrl.text.trim();
      }
      if (_tenureCtrl.text.trim().isNotEmpty) {
        attrs['tenure'] = _tenureCtrl.text.trim();
      }
      if (_employmentType != null && _employmentType!.isNotEmpty) {
        attrs['employment_type'] = _employmentType;
      }
    }

    final phoneVal = _phoneCtrl.value;
    final phone = phoneVal.nsn.trim().isEmpty ? null : phoneVal.international;
    final closeStr = _expectedCloseDate == null
        ? null
        : '${_expectedCloseDate!.year.toString().padLeft(4, '0')}-${_expectedCloseDate!.month.toString().padLeft(2, '0')}-${_expectedCloseDate!.day.toString().padLeft(2, '0')}';

    final params = CreateCrmDealParams(
      contactId: isEditing ? null : _contactId,
      name: _nameCtrl.text.trim().isEmpty ? null : _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim(),
      phone: phone,
      title: title.isNotEmpty ? title : _nameCtrl.text.trim(),
      pipelineId: _pipelineId,
      stageId: _stageId,
      valuePaise: valuePaise,
      priority: _priority,
      source: _source,
      expectedCloseDate: closeStr,
      ownerId: _ownerId,
      attributes: attrs,
    );

    setState(() => _saving = true);
    try {
      if (isEditing && widget.onUpdate != null) {
        final diff = UpdateCrmDealParams.diff(
          original: widget.deal!,
          next: params,
        );
        if (!diff.isEmpty) await widget.onUpdate!(diff);
        if (!mounted) return;
        showAppSnack(context, 'Deal updated');
        Navigator.of(context).pop(true);
      } else if (widget.onCreate != null) {
        await widget.onCreate!(params);
        if (!mounted) return;
        showAppSnack(context, 'Deal created');
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final pipeline = _selectedPipeline;
    final stages = pipeline?.stages ?? const <CrmPipelineStage>[];
    final validStage =
        stages.any((s) => s.id == _stageId) ? _stageId : null;
    final ownerLabel = _ownerId == null || _ownerId!.isEmpty
        ? 'Unassigned — let rules decide'
        : widget.owners
                .where((o) => o.id == _ownerId)
                .map((o) => o.name)
                .firstOrNull ??
            'Owner #$_ownerId';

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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isEditing ? 'Edit deal' : 'New deal',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                IconButton(
                  tooltip: 'Close',
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            if (!isEditing) ...[
              const SizedBox(height: AppSpacing.sm),
              _section(context, 'CONTACT'),
              const SizedBox(height: AppSpacing.xs),
              AppCard(
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                onTap: _pickContact,
                child: Row(
                  children: [
                    Icon(
                      Icons.person_search_outlined,
                      color: AppColors.subtitle(context),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Text(
                        _contactLabel ??
                            'Search existing contacts by name or phone…',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              AppInput(controller: _nameCtrl, label: 'Name'),
              const SizedBox(height: AppSpacing.sm),
              AppInput(
                controller: _emailCtrl,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppSpacing.sm),
              AppPhoneInput(controller: _phoneCtrl, labelText: 'Phone'),
              const SizedBox(height: AppSpacing.lg),
            ],
            _section(context, 'DEAL'),
            const SizedBox(height: AppSpacing.xs),
            AppInput(
              controller: _titleCtrl,
              label: 'Deal title',
              hint: 'e.g. 3BHK Whitefield, Home Loan',
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _pipelineId.isEmpty ? null : _pipelineId,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Pipeline',
                      border: OutlineInputBorder(),
                    ),
                    items: widget.pipelines
                        .map(
                          (p) => DropdownMenuItem(
                            value: p.id,
                            child: Text(p.name, overflow: TextOverflow.ellipsis),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) {
                        setState(() {
                          _pipelineId = v;
                          _stageId = null;
                        });
                      }
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: validStage,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Stage',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem(
                        value: null,
                        child: Text('First stage'),
                      ),
                      ...stages.map(
                        (s) => DropdownMenuItem(
                          value: s.id,
                          child: Text(s.name, overflow: TextOverflow.ellipsis),
                        ),
                      ),
                    ],
                    onChanged: (v) => setState(() => _stageId = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: AppInput(
                    controller: _valueCtrl,
                    label: 'Value (₹)',
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _priority,
                    decoration: const InputDecoration(
                      labelText: 'Priority',
                      border: OutlineInputBorder(),
                    ),
                    items: _priorities
                        .map((p) =>
                            DropdownMenuItem(value: p.$1, child: Text(p.$2)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _priority = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _source,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Source',
                border: OutlineInputBorder(),
              ),
              items: _sources
                  .map((s) => DropdownMenuItem(value: s.$1, child: Text(s.$2)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _source = v);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.event_outlined, size: 18),
              label: Text(
                _expectedCloseDate == null
                    ? 'Expected close date'
                    : 'Close: ${shortDate(_expectedCloseDate)}',
              ),
              onPressed: _pickCloseDate,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppCard(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.md,
                vertical: AppSpacing.sm,
              ),
              onTap: _pickOwner,
              child: Row(
                children: [
                  Icon(
                    Icons.person_outline_rounded,
                    color: AppColors.subtitle(context),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Owner',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: AppColors.subtitle(context),
                          ),
                        ),
                        Text(
                          ownerLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            if (pipeline?.isFinance == true) ...[
              const SizedBox(height: AppSpacing.lg),
              _section(context, 'FINANCE & INSURANCE DETAILS'),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<String>(
                initialValue:
                    _products.contains(_product) ? _product : null,
                isExpanded: true,
                decoration: const InputDecoration(
                  labelText: 'Product',
                  border: OutlineInputBorder(),
                ),
                items: _products
                    .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (v) => setState(() => _product = v),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: AppInput(
                      controller: _amountCtrl,
                      label: 'Amount',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppInput(
                      controller: _tenureCtrl,
                      label: 'Tenure',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue: _employmentTypes.contains(_employmentType)
                    ? _employmentType
                    : null,
                decoration: const InputDecoration(
                  labelText: 'Employment type',
                  border: OutlineInputBorder(),
                ),
                items: _employmentTypes
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _employmentType = v),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: isEditing ? 'Save changes' : 'Create deal',
              isLoading: _saving,
              onPressed: _submit,
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: AppColors.subtitle(context)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String label) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.6,
        color: AppColors.subtitle(context),
      ),
    );
  }
}
