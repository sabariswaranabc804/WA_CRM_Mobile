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
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_params.dart';
import 'package:wa_crm_mobile/features/crm/leads/presentation/controllers/crm_leads_controller.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

/// Create / Edit Lead modal matching the exact fields in MODULE_REPORT.md:
/// - Create (14): Contact (optional), Name*, Company, Phone, Email, Industry,
///   Location, Source, Status, Score (0–100), Estimated value (₹),
///   Next follow-up, Owner, Notes.
/// - Edit (13): Same fields except no Contact picker.
class CrmLeadFormSheet extends ConsumerStatefulWidget {
  final CrmLead? lead;

  const CrmLeadFormSheet({super.key, this.lead});

  @override
  ConsumerState<CrmLeadFormSheet> createState() => _CrmLeadFormSheetState();
}

class _CrmLeadFormSheetState extends ConsumerState<CrmLeadFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _companyController;
  late final PhoneController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _industryController;
  late final TextEditingController _locationController;
  late final TextEditingController _scoreController;
  late final TextEditingController _valueController;
  late final TextEditingController _notesController;

  String? _selectedContactId;
  String? _selectedContactLabel;
  late String _source;
  late String _status;
  String? _ownerId;
  DateTime? _nextFollowUp;
  bool _saving = false;

  bool get isEditing => widget.lead != null;

  static const _fallbackSources = [
    'whatsapp',
    'website_form',
    'facebook_ads',
    'instagram',
    'google_ads',
    'referral',
    'campaign',
    'walk_in',
    'phone',
    'email',
    'event',
    'import',
    'manual',
    'other',
    'chatbot',
    'ctwa_ad',
  ];

  static const _statuses = [
    ('new', 'New'),
    ('contacted', 'Contacted'),
    ('qualified', 'Qualified'),
    ('unqualified', 'Unqualified'),
  ];

  @override
  void initState() {
    super.initState();
    final l = widget.lead;
    _nameController = TextEditingController(text: l?.name ?? '');
    _companyController = TextEditingController(text: l?.company ?? '');
    _phoneController = PhoneController(
      initialValue: _parsePhone(l?.phone ?? ''),
    );
    _emailController = TextEditingController(text: l?.email ?? '');
    _industryController = TextEditingController(text: l?.industry ?? '');
    _locationController = TextEditingController(text: l?.location ?? '');
    _scoreController = TextEditingController(text: '${l?.score ?? 0}');
    _valueController = TextEditingController(
      text: (l?.estimatedValuePaise != null && l!.estimatedValuePaise! > 0)
          ? (l.estimatedValuePaise! / 100).toStringAsFixed(0)
          : '',
    );
    _notesController = TextEditingController(text: l?.notes ?? '');
    _source = (l?.source != null && l!.source!.isNotEmpty)
        ? l.source!
        : 'manual';
    _status = (l != null && l.status != 'converted') ? l.status : 'new';
    _ownerId = l?.ownerId;
    _nextFollowUp = l?.nextFollowUpAt != null
        ? DateTime.tryParse(l!.nextFollowUpAt!)?.toLocal()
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

  String _formatSourceLabel(String key) {
    if (key == 'ctwa_ad') return 'WhatsApp ad';
    final cleaned = key.replaceAll('_', ' ').trim();
    if (cleaned.isEmpty) return key;
    return cleaned[0].toUpperCase() + cleaned.substring(1);
  }

  String _ownerLabel(List<CrmLeadOwnerOption> owners) {
    if (_ownerId == null || _ownerId!.isEmpty) return 'Unassigned';
    final match = owners.where((o) => o.id == _ownerId);
    return match.isNotEmpty ? match.first.name : 'Owner #$_ownerId';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _industryController.dispose();
    _locationController.dispose();
    _scoreController.dispose();
    _valueController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickContact() async {
    try {
      final paged = await ref
          .read(contactsRepositoryProvider)
          .listContacts(const ListContactsParams(limit: 50, offset: 0));
      if (!mounted) return;
      final options = <AppSelectOption<Contact?>>[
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
      ];
      final picked = await showAppSelectSheet<Contact?>(
        context,
        title: 'Link existing contact',
        selectedValue: null,
        options: options,
      );
      if (!mounted) return;
      if (picked == null) {
        setState(() {
          _selectedContactId = null;
          _selectedContactLabel = null;
        });
        return;
      }
      setState(() {
        _selectedContactId = picked.id;
        _selectedContactLabel = '${picked.displayName} (${picked.phone})';
        if (_nameController.text.trim().isEmpty) {
          _nameController.text = picked.displayName;
        }
        if (picked.phone.trim().isNotEmpty) {
          _phoneController.value = _parsePhone(picked.phone);
        }
        if (_emailController.text.trim().isEmpty &&
            picked.email != null &&
            picked.email!.isNotEmpty) {
          _emailController.text = picked.email!;
        }
      });
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _pickOwner(List<CrmLeadOwnerOption> owners) async {
    final picked = await showAppSelectSheet<String>(
      context,
      title: 'Assign owner',
      selectedValue: _ownerId ?? '__unassigned__',
      options: [
        const AppSelectOption(
          value: '__unassigned__',
          label: 'Unassigned',
          icon: Icons.person_off_outlined,
        ),
        ...owners.map((o) => AppSelectOption(value: o.id, label: o.name)),
      ],
    );
    if (picked != null && mounted) {
      setState(() {
        _ownerId = picked == '__unassigned__' ? null : picked;
      });
    }
  }

  CreateCrmLeadParams? _buildParams() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      showAppSnack(context, 'Lead name is required', isError: true);
      return null;
    }

    final phoneVal = _phoneController.value;
    final phone = phoneVal.nsn.trim().isEmpty ? null : phoneVal.international;
    final email = _emailController.text.trim().isEmpty
        ? null
        : _emailController.text.trim();

    final score = int.tryParse(_scoreController.text.trim()) ?? 0;
    if (score < 0 || score > 100) {
      showAppSnack(
        context,
        'Score must be a whole number from 0 to 100',
        isError: true,
      );
      return null;
    }

    int valuePaise = 0;
    final rawVal = _valueController.text.trim();
    if (rawVal.isNotEmpty) {
      final parsed = double.tryParse(rawVal);
      if (parsed == null || parsed < 0) {
        showAppSnack(
          context,
          'Estimated value must be a positive amount',
          isError: true,
        );
        return null;
      }
      valuePaise = (parsed * 100).round();
    }

    return CreateCrmLeadParams(
      contactId: isEditing ? null : _selectedContactId,
      name: name,
      company: _companyController.text.trim().isEmpty
          ? null
          : _companyController.text.trim(),
      phone: phone,
      email: email,
      industry: _industryController.text.trim().isEmpty
          ? null
          : _industryController.text.trim(),
      location: _locationController.text.trim().isEmpty
          ? null
          : _locationController.text.trim(),
      source: _source,
      status: _status,
      score: score,
      estimatedValuePaise: valuePaise,
      nextFollowUpAt: _nextFollowUp?.toUtc().toIso8601String(),
      ownerId: _ownerId,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );
  }

  Future<void> _submit() async {
    if (_saving) return;
    final params = _buildParams();
    if (params == null) return;

    setState(() => _saving = true);
    try {
      final controller = ref.read(crmLeadsControllerProvider.notifier);
      if (isEditing) {
        final diff = UpdateCrmLeadParams.diff(
          original: widget.lead!,
          next: params,
        );
        if (diff.isEmpty) {
          Navigator.of(context).pop();
          return;
        }
        final updated = await controller.updateLead(widget.lead!.id, diff);
        if (!mounted) return;
        showAppSnack(context, 'Lead updated');
        Navigator.of(context).pop(updated);
      } else {
        final result = await controller.createLead(params);
        if (!mounted) return;
        if (result.duplicateCount > 0) {
          showAppSnack(
            context,
            'Lead created. ${result.duplicateCount} other open lead(s) share this phone or email.',
          );
        } else {
          showAppSnack(context, 'Lead created');
        }
        Navigator.of(context).pop(result.lead);
      }
    } catch (e) {
      if (!mounted) return;
      showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _pickFollowUp() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _nextFollowUp ?? now.add(const Duration(days: 1)),
      firstDate: now.subtract(const Duration(days: 1)),
      lastDate: DateTime(now.year + 5),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_nextFollowUp ?? now),
    );
    if (!mounted) return;
    setState(() {
      _nextFollowUp = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? 10,
        time?.minute ?? 0,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final leadState = ref.watch(crmLeadsControllerProvider);
    final rawSources = leadState.availableSources.isNotEmpty
        ? leadState.availableSources
        : _fallbackSources;
    final sources = rawSources.contains(_source)
        ? rawSources
        : [_source, ...rawSources];
    final owners = leadState.availableOwners;
    final title = isEditing
        ? 'Edit ${widget.lead!.reference ?? widget.lead!.name}'
        : 'Create lead';

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxl,
        ),
        child: Form(
          key: _formKey,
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
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              if (!isEditing) ...[
                const SizedBox(height: AppSpacing.sm),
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Contact (optional)',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: AppColors.subtitle(context),
                              ),
                            ),
                            Text(
                              _selectedContactLabel ??
                                  'Search existing contacts by name or phone…',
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
              ],
              const SizedBox(height: AppSpacing.md),
              AppInput(controller: _nameController, label: 'Name *'),
              const SizedBox(height: AppSpacing.md),
              AppInput(controller: _companyController, label: 'Company'),
              const SizedBox(height: AppSpacing.md),
              AppPhoneInput(controller: _phoneController, labelText: 'Phone'),
              const SizedBox(height: AppSpacing.md),
              AppInput(
                controller: _emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: AppInput(
                      controller: _industryController,
                      label: 'Industry',
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppInput(
                      controller: _locationController,
                      label: 'Location',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _source,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Source',
                        border: OutlineInputBorder(),
                      ),
                      items: sources
                          .map(
                            (s) => DropdownMenuItem(
                              value: s,
                              child: Text(
                                _formatSourceLabel(s),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _source = v);
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _status,
                      decoration: const InputDecoration(
                        labelText: 'Status',
                        border: OutlineInputBorder(),
                      ),
                      items: _statuses
                          .map(
                            (s) => DropdownMenuItem(
                              value: s.$1,
                              child: Text(s.$2),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _status = v);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: AppInput(
                      controller: _scoreController,
                      label: 'Score (0–100)',
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: AppInput(
                      controller: _valueController,
                      label: 'Estimated value (₹)',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.schedule_rounded, size: 18),
                      label: Text(
                        _nextFollowUp == null
                            ? 'Next follow-up'
                            : 'Follow-up: ${fullDateTime(_nextFollowUp)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onPressed: _pickFollowUp,
                    ),
                  ),
                  if (_nextFollowUp != null) ...[
                    const SizedBox(width: AppSpacing.xs),
                    IconButton(
                      tooltip: 'Clear follow-up',
                      icon: const Icon(Icons.close_rounded, size: 19),
                      onPressed: () => setState(() => _nextFollowUp = null),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              AppCard(
                margin: EdgeInsets.zero,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                onTap: () => _pickOwner(owners),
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
                            _ownerLabel(owners),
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
              ),
              const SizedBox(height: AppSpacing.md),
              AppInput(
                controller: _notesController,
                label: 'Notes',
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: isEditing ? 'Save' : 'Create lead',
                isLoading: _saving,
                onPressed: _submit,
              ),
              const SizedBox(height: AppSpacing.xs),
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
      ),
    );
  }
}
