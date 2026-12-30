import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/crm/deals/data/crm_deals_repository.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/data/crm_leads_repository.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

const kDocTypes = <(String, String)>[
  ('contract', 'Contract'),
  ('proposal', 'Proposal'),
  ('quotation', 'Quotation'),
  ('invoice', 'Invoice'),
  ('agreement', 'Agreement'),
  ('brochure', 'Brochure'),
  ('kyc', 'KYC'),
  ('document', 'Document'),
  ('other', 'Other'),
];

class DocumentsFilterSelection {
  final String relatedType;
  final String uploadedBy;
  final String tag;

  const DocumentsFilterSelection({
    required this.relatedType,
    required this.uploadedBy,
    required this.tag,
  });
}

class CrmDocumentsFilterSheet extends StatefulWidget {
  final String initialRelatedType;
  final String initialUploadedBy;
  final String initialTag;
  final List<String> tags;

  const CrmDocumentsFilterSheet({
    super.key,
    required this.initialRelatedType,
    required this.initialUploadedBy,
    required this.initialTag,
    required this.tags,
  });

  @override
  State<CrmDocumentsFilterSheet> createState() =>
      _CrmDocumentsFilterSheetState();
}

class _CrmDocumentsFilterSheetState extends State<CrmDocumentsFilterSheet> {
  late String _relatedType;
  late String _uploadedBy;
  late String _tag;

  @override
  void initState() {
    super.initState();
    _relatedType = widget.initialRelatedType;
    _uploadedBy = widget.initialUploadedBy;
    _tag = widget.initialTag;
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
              'Filter Documents',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<String>(
              initialValue: _relatedType,
              decoration: const InputDecoration(
                labelText: 'Related to',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('All records')),
                DropdownMenuItem(value: 'deal', child: Text('Deals')),
                DropdownMenuItem(value: 'lead', child: Text('Leads')),
                DropdownMenuItem(value: 'contact', child: Text('Contacts')),
                DropdownMenuItem(value: 'none', child: Text('Not linked')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _relatedType = v);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _uploadedBy,
              decoration: const InputDecoration(
                labelText: 'Uploaded by',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'all', child: Text('Anyone')),
                DropdownMenuItem(value: 'me', child: Text('Uploaded by me')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _uploadedBy = v);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: widget.tags.contains(_tag) ? _tag : 'all',
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Tag',
                border: OutlineInputBorder(),
              ),
              items: [
                const DropdownMenuItem(value: 'all', child: Text('All tags')),
                ...widget.tags.map(
                  (t) => DropdownMenuItem(
                    value: t,
                    child: Text(t, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _tag = v);
              },
            ),
            const SizedBox(height: AppSpacing.xl),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => setState(() {
                        _relatedType = 'all';
                        _uploadedBy = 'all';
                        _tag = 'all';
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
                        DocumentsFilterSelection(
                          relatedType: _relatedType,
                          uploadedBy: _uploadedBy,
                          tag: _tag,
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

/// Upload / Edit CRM document modal matching `DOCUMENTS_MODULE_REPORT.md`.
class CrmDocumentFormSheet extends ConsumerStatefulWidget {
  final CrmDocumentItem? document;
  final String? relatedLabel;
  final String? shareLinkedLabel;
  final String? shareLinkedHelper;
  final Future<void> Function({
    required String filePath,
    required String fileName,
    String? name,
    required String category,
    String? description,
    String? tags,
    String? relatedType,
    String? relatedId,
    bool shareLinked,
  })? onUpload;
  final Future<void> Function({
    required String name,
    required String category,
    String? description,
    String? tags,
  })? onUpdate;

  const CrmDocumentFormSheet({
    super.key,
    this.document,
    this.relatedLabel,
    this.shareLinkedLabel,
    this.shareLinkedHelper,
    this.onUpload,
    this.onUpdate,
  });

  @override
  ConsumerState<CrmDocumentFormSheet> createState() =>
      _CrmDocumentFormSheetState();
}

class _CrmDocumentFormSheetState extends ConsumerState<CrmDocumentFormSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _tagsCtrl;
  late final TextEditingController _descCtrl;
  late String _category;
  String? _filePath;
  String? _fileName;
  String _relatedType = ''; // '' | 'deal' | 'lead'
  String? _relatedId;
  String? _relatedRecordLabel;
  bool _shareLinked = false;
  bool _saving = false;

  static const _maxBytes = 20 * 1024 * 1024;

  bool get isEditing => widget.document != null;

  static const _allowedExts = [
    'pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx',
    'png', 'jpg', 'jpeg', 'webp', 'csv', 'txt',
  ];

  @override
  void initState() {
    super.initState();
    final d = widget.document;
    _nameCtrl = TextEditingController(text: d?.name ?? '');
    _tagsCtrl = TextEditingController(text: d?.tags.join(', ') ?? '');
    _descCtrl = TextEditingController(text: d?.description ?? '');
    _category = (d?.category != null &&
            kDocTypes.any((t) => t.$1 == d!.category!.toLowerCase()))
        ? d!.category!.toLowerCase()
        : 'document';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _tagsCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: _allowedExts,
    );
    if (picked == null || picked.path == null || !mounted) return;
    final size = await File(picked.path!).length();
    if (!mounted) return;
    if (size > _maxBytes) {
      showAppSnack(
        context,
        'File exceeds the 20 MB upload limit.',
        isError: true,
      );
      return;
    }
    setState(() {
      _filePath = picked.path;
      _fileName = picked.name;
      if (_nameCtrl.text.trim().isEmpty) {
        _nameCtrl.text = picked.name;
      }
    });
  }

  Future<void> _pickRelatedRecord() async {
    try {
      if (_relatedType == 'deal') {
        final deals = await ref
            .read(crmDealsRepositoryProvider)
            .getDeals(pipelineId: '', limit: 100);
        if (!mounted) return;
        final picked = await showAppSelectSheet<String>(
          context,
          title: 'Select deal',
          selectedValue: _relatedId ?? '',
          options: deals
              .map(
                (d) => AppSelectOption(
                  value: d.id,
                  label: d.displayTitle,
                  subtitle: d.contactName,
                ),
              )
              .toList(),
        );
        if (picked != null && mounted) {
          final match = deals.where((d) => d.id == picked);
          setState(() {
            _relatedId = picked;
            _relatedRecordLabel =
                match.isNotEmpty ? match.first.displayTitle : 'Deal #$picked';
          });
        }
      } else if (_relatedType == 'lead') {
        final page = await ref
            .read(crmLeadsRepositoryProvider)
            .getLeads(limit: 100);
        if (!mounted) return;
        final picked = await showAppSelectSheet<String>(
          context,
          title: 'Select lead',
          selectedValue: _relatedId ?? '',
          options: page.items
              .map(
                (l) => AppSelectOption(
                  value: l.id,
                  label: l.name,
                  subtitle: l.reference,
                ),
              )
              .toList(),
        );
        if (picked != null && mounted) {
          final match = page.items.where((l) => l.id == picked);
          setState(() {
            _relatedId = picked;
            _relatedRecordLabel =
                match.isNotEmpty ? match.first.name : 'Lead #$picked';
          });
        }
      }
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    }
  }

  Future<void> _submit() async {
    if (!isEditing && (_filePath == null || _fileName == null)) {
      showAppSnack(context, 'Choose a file to upload', isError: true);
      return;
    }
    setState(() => _saving = true);
    try {
      if (isEditing && widget.onUpdate != null) {
        await widget.onUpdate!(
          name: _nameCtrl.text.trim().isEmpty
              ? widget.document!.name
              : _nameCtrl.text.trim(),
          category: _category,
          tags: _tagsCtrl.text,
          description: _descCtrl.text,
        );
        if (!mounted) return;
        showAppSnack(context, 'Document updated');
      } else if (widget.onUpload != null) {
        await widget.onUpload!(
          filePath: _filePath!,
          fileName: _fileName!,
          name: _nameCtrl.text,
          category: _category,
          tags: _tagsCtrl.text,
          description: _descCtrl.text,
          relatedType: _relatedType.isEmpty ? null : _relatedType,
          relatedId: _relatedId,
          shareLinked: _shareLinked,
        );
        if (!mounted) return;
        showAppSnack(context, 'Document uploaded');
      }
      Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) showAppSnack(context, apiErrorMessage(e), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
              isEditing ? 'Edit document' : 'Upload document',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.md),
            if (!isEditing) ...[
              OutlinedButton.icon(
                icon: const Icon(Icons.upload_file_rounded, size: 18),
                label: Text(_fileName ?? 'Browse file (up to 20 MB)'),
                onPressed: _pickFile,
              ),
              const SizedBox(height: 4),
              Text(
                'PDF, Word, Excel, PowerPoint, images, CSV or TXT',
                style: TextStyle(
                  fontSize: 11.5,
                  color: AppColors.subtitle(context),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
            AppInput(controller: _nameCtrl, label: 'Name'),
            const SizedBox(height: AppSpacing.sm),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Type',
                border: OutlineInputBorder(),
              ),
              items: kDocTypes
                  .map((t) => DropdownMenuItem(value: t.$1, child: Text(t.$2)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            if (!isEditing &&
                widget.relatedLabel != null &&
                widget.relatedLabel!.isNotEmpty) ...[
              InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Related to',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                child: Text(widget.relatedLabel!),
              ),
              const SizedBox(height: AppSpacing.sm),
            ] else if (!isEditing) ...[
              DropdownButtonFormField<String>(
                initialValue: _relatedType,
                decoration: const InputDecoration(
                  labelText: 'Related to',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: '',
                    child: Text('Nothing (shared document)'),
                  ),
                  DropdownMenuItem(value: 'deal', child: Text('A deal')),
                  DropdownMenuItem(value: 'lead', child: Text('A lead')),
                ],
                onChanged: (v) {
                  if (v == null) return;
                  setState(() {
                    _relatedType = v;
                    _relatedId = null;
                    _relatedRecordLabel = null;
                    _shareLinked = false;
                  });
                },
              ),
              if (_relatedType.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  icon: const Icon(Icons.link_rounded, size: 18),
                  label: Text(
                    _relatedRecordLabel ??
                        (_relatedType == 'deal'
                            ? 'Choose a deal…'
                            : 'Choose a lead…'),
                  ),
                  onPressed: _pickRelatedRecord,
                ),
              ],
              const SizedBox(height: AppSpacing.sm),
            ],
            if (!isEditing &&
                (widget.shareLinkedLabel != null ||
                    (_relatedType.isNotEmpty && _relatedId != null))) ...[
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _shareLinked,
                onChanged: (v) => setState(() => _shareLinked = v ?? false),
                title: Text(
                  widget.shareLinkedLabel ??
                      (_relatedType == 'deal'
                          ? 'Also show on the lead'
                          : 'Also show on the deal'),
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: widget.shareLinkedHelper == null
                    ? null
                    : Text(
                        widget.shareLinkedHelper!,
                        style: const TextStyle(fontSize: 11.5),
                      ),
              ),
            ],
            AppInput(
              controller: _tagsCtrl,
              label: 'Tags',
              hint: 'signed, client, 2026',
            ),
            const SizedBox(height: AppSpacing.sm),
            AppInput(
              controller: _descCtrl,
              label: 'Description',
              maxLines: 3,
            ),
            const SizedBox(height: AppSpacing.xl),
            AppButton(
              label: isEditing ? 'Save' : 'Upload',
              isLoading: _saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
