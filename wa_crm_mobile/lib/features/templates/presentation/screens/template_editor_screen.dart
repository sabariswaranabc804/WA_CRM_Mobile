import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/whatsapp_template_preview.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

class _EditableVariable {
  final int index;
  final TextEditingController nameCtrl;
  final TextEditingController sampleCtrl;

  _EditableVariable({
    required this.index,
    required String name,
    required String sample,
  })  : nameCtrl = TextEditingController(text: name),
        sampleCtrl = TextEditingController(text: sample);

  void dispose() {
    nameCtrl.dispose();
    sampleCtrl.dispose();
  }
}

class _EditableButton {
  String type;
  final TextEditingController textCtrl;
  final TextEditingController urlCtrl;
  final TextEditingController urlExampleCtrl;
  final TextEditingController phoneCtrl;
  final TextEditingController copyCodeCtrl;
  String? flowId;
  String flowAction;
  final TextEditingController navigateScreenCtrl;

  _EditableButton({
    required this.type,
    String text = '',
    String url = '',
    String urlExample = '',
    String phone = '',
    String copyCode = '',
    this.flowId,
    this.flowAction = 'navigate',
    String navigateScreen = '',
  })  : textCtrl = TextEditingController(text: text),
        urlCtrl = TextEditingController(text: url),
        urlExampleCtrl = TextEditingController(text: urlExample),
        phoneCtrl = TextEditingController(text: phone),
        copyCodeCtrl = TextEditingController(text: copyCode),
        navigateScreenCtrl = TextEditingController(text: navigateScreen);

  factory _EditableButton.fromModel(TemplateButton b) => _EditableButton(
        type: b.upperType,
        text: b.text,
        url: b.url ?? '',
        urlExample: b.urlExample ?? '',
        phone: b.phoneNumber ?? '',
        copyCode: b.example ?? '',
        flowId: b.flowId,
        flowAction: b.flowAction ?? 'navigate',
        navigateScreen: b.navigateScreen ?? '',
      );

  TemplateButton toModel() => TemplateButton(
        type: type,
        text: textCtrl.text.trim(),
        url: type == 'URL' ? urlCtrl.text.trim() : null,
        urlExample: type == 'URL' ? urlExampleCtrl.text.trim() : null,
        phoneNumber: type == 'PHONE_NUMBER' ? phoneCtrl.text.trim() : null,
        example: type == 'COPY_CODE' ? copyCodeCtrl.text.trim() : null,
        flowId: type == 'FLOW' ? flowId : null,
        flowAction: type == 'FLOW' ? flowAction : null,
        navigateScreen: type == 'FLOW' ? navigateScreenCtrl.text.trim() : null,
      );

  void dispose() {
    textCtrl.dispose();
    urlCtrl.dispose();
    urlExampleCtrl.dispose();
    phoneCtrl.dispose();
    copyCodeCtrl.dispose();
    navigateScreenCtrl.dispose();
  }
}

class TemplateEditorScreen extends ConsumerStatefulWidget {
  final MessageTemplate? template;

  const TemplateEditorScreen({super.key, this.template});

  @override
  ConsumerState<TemplateEditorScreen> createState() =>
      _TemplateEditorScreenState();
}

class _TemplateEditorScreenState extends ConsumerState<TemplateEditorScreen> {
  final _nameCtrl = TextEditingController();
  final _langCtrl = TextEditingController(text: 'en');
  final _subjectCtrl = TextEditingController();
  final _headerTextCtrl = TextEditingController();
  final _headerSampleCtrl = TextEditingController();
  final _headerMediaCtrl = TextEditingController();
  final _bodyCtrl = TextEditingController();
  final _footerCtrl = TextEditingController();

  String _channel = 'whatsapp';
  String _category = 'MARKETING';
  String _headerType = 'NONE';
  bool _showLivePreview = false;
  bool _isUploadingMedia = false;
  bool _isSubmitting = false;

  final List<_EditableVariable> _variables = [];
  final List<_EditableButton> _buttons = [];
  List<WhatsappFlowOption> _flows = [];
  bool _loadingFlows = false;

  bool get _isEdit => widget.template != null;
  bool get _isWhatsApp => _channel == 'whatsapp';
  bool get _isEmail => _channel == 'email';

  @override
  void initState() {
    super.initState();
    final t = widget.template;
    if (t != null) {
      _channel = t.normalizedChannel;
      _category = t.category.isNotEmpty ? t.category.toUpperCase() : 'MARKETING';
      _nameCtrl.text = t.name;
      _langCtrl.text = t.language.isNotEmpty ? t.language : 'en';
      _subjectCtrl.text = t.subject ?? '';
      _headerType = t.effectiveHeaderType ?? 'NONE';
      _headerTextCtrl.text = t.headerText;
      _headerSampleCtrl.text = t.headerSample ?? '';
      _headerMediaCtrl.text = t.headerMediaUrl ?? '';
      _bodyCtrl.text = t.bodyText;
      _footerCtrl.text = t.footerText;
      for (final b in t.effectiveButtons) {
        _buttons.add(_EditableButton.fromModel(b));
      }
      _syncVariablesFromBody(initialMeta: t.variables);
    }
    _loadFlows();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _langCtrl.dispose();
    _subjectCtrl.dispose();
    _headerTextCtrl.dispose();
    _headerSampleCtrl.dispose();
    _headerMediaCtrl.dispose();
    _bodyCtrl.dispose();
    _footerCtrl.dispose();
    for (final v in _variables) {
      v.dispose();
    }
    for (final b in _buttons) {
      b.dispose();
    }
    super.dispose();
  }

  Future<void> _loadFlows() async {
    setState(() => _loadingFlows = true);
    try {
      final items =
          await ref.read(templatesRepositoryProvider).listWhatsappFlows();
      if (!mounted) return;
      setState(() {
        _flows = items;
        _loadingFlows = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loadingFlows = false);
    }
  }

  List<int> _extractBodyIndices(String text) {
    final set = <int>{};
    for (final m in RegExp(r'\{\{(\d+)\}\}').allMatches(text)) {
      final n = int.tryParse(m.group(1) ?? '');
      if (n != null && n > 0) set.add(n);
    }
    final list = set.toList()..sort();
    return list;
  }

  void _syncVariablesFromBody({List<TemplateVariable>? initialMeta}) {
    final indices = _extractBodyIndices(_bodyCtrl.text);
    final existingByIndex = <int, _EditableVariable>{
      for (final v in _variables) v.index: v,
    };

    final next = <_EditableVariable>[];
    for (final idx in indices) {
      if (existingByIndex.containsKey(idx)) {
        next.add(existingByIndex.remove(idx)!);
      } else {
        final meta = (initialMeta != null && idx - 1 < initialMeta.length)
            ? initialMeta[idx - 1]
            : null;
        next.add(
          _EditableVariable(
            index: idx,
            name: (meta?.name.isNotEmpty ?? false) ? meta!.name : 'var_$idx',
            sample: meta?.sample ?? '',
          ),
        );
      }
    }

    for (final unused in existingByIndex.values) {
      unused.dispose();
    }

    _variables
      ..clear()
      ..addAll(next);
  }

  void _insertNextVariable() {
    final indices = _extractBodyIndices(_bodyCtrl.text);
    final nextNum = indices.isEmpty ? 1 : (indices.last + 1);
    final token = '{{$nextNum}}';
    final sel = _bodyCtrl.selection;
    final text = _bodyCtrl.text;
    final insertAt = sel.isValid && sel.start >= 0 ? sel.start : text.length;
    final endAt = sel.isValid && sel.end >= 0 ? sel.end : insertAt;
    final updated = text.replaceRange(insertAt, endAt, token);
    _bodyCtrl.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: insertAt + token.length),
    );
    _syncVariablesFromBody();
    setState(() {});
  }

  Future<void> _pickAndUploadHeaderMedia() async {
    final extensions = switch (_headerType) {
      'IMAGE' => ['jpg', 'jpeg', 'png'],
      'VIDEO' => ['mp4', '3gp'],
      'DOCUMENT' => ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'txt'],
      _ => <String>[],
    };

    final picked = await FilePicker.pickFile(
      type: extensions.isEmpty ? FileType.any : FileType.custom,
      allowedExtensions: extensions.isEmpty ? null : extensions,
    );
    if (picked == null || picked.path == null || picked.path!.isEmpty || !mounted) {
      return;
    }

    setState(() => _isUploadingMedia = true);
    try {
      final uploaded =
          await ref.read(templatesRepositoryProvider).uploadHeaderMedia(
                headerType: _headerType,
                fileName: picked.name,
                filePath: picked.path,
              );
      if (!mounted) return;
      _headerMediaCtrl.text = uploaded.url;
      setState(() => _isUploadingMedia = false);
      showAppSnack(context, 'Uploaded ${picked.name}');
    } catch (e) {
      if (!mounted) return;
      setState(() => _isUploadingMedia = false);
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Media upload failed',
        isError: true,
      );
    }
  }

  void _addButton(String type) {
    if (_buttons.length >= 10) {
      showAppSnack(context, 'Maximum 10 buttons allowed', isError: true);
      return;
    }
    if (type == 'URL' && _buttons.where((b) => b.type == 'URL').length >= 2) {
      showAppSnack(context, 'Maximum 2 URL buttons allowed', isError: true);
      return;
    }
    if ((type == 'PHONE_NUMBER' || type == 'COPY_CODE' || type == 'FLOW') &&
        _buttons.any((b) => b.type == type)) {
      showAppSnack(context, 'Only 1 $type button allowed', isError: true);
      return;
    }
    setState(() {
      _buttons.add(
        _EditableButton(
          type: type,
          text: type == 'COPY_CODE' ? 'Copy code' : '',
          flowId: type == 'FLOW' && _flows.isNotEmpty ? _flows.first.id : null,
        ),
      );
    });
  }

  List<String> _validate() {
    final errors = <String>[];
    final name = _isWhatsApp
        ? TemplateUpsertParams.normalizeWhatsAppName(_nameCtrl.text)
        : _nameCtrl.text.trim();
    if (name.isEmpty) errors.add('Template name is required.');
    if (_langCtrl.text.trim().isEmpty) errors.add('Language code is required.');
    if (_isEmail && _subjectCtrl.text.trim().isEmpty) {
      errors.add('Email subject is required.');
    }
    if (_bodyCtrl.text.trim().isEmpty) errors.add('Body content is required.');

    // Check sequential {{1}}..{{n}} variables
    final indices = _extractBodyIndices(_bodyCtrl.text);
    for (var i = 0; i < indices.length; i++) {
      if (indices[i] != i + 1) {
        errors.add('Body variables must be sequential starting at {{1}}.');
        break;
      }
    }

    for (final v in _variables) {
      if (v.nameCtrl.text.trim().isEmpty) {
        errors.add('Variable {{${v.index}}} field name cannot be empty.');
      }
      if (_isWhatsApp && v.sampleCtrl.text.trim().isEmpty) {
        errors.add('Sample value for {{${v.index}}} is required.');
      }
    }

    if (_isWhatsApp) {
      if (_headerType == 'TEXT') {
        final ht = _headerTextCtrl.text.trim();
        if (ht.isEmpty) {
          errors.add('Text header content cannot be empty.');
        } else {
          final matches = RegExp(r'\{\{(\d+)\}\}').allMatches(ht).toList();
          if (matches.length > 1 ||
              (matches.length == 1 && matches.first.group(1) != '1')) {
            errors.add('Header text supports at most one variable: {{1}}.');
          }
          if (matches.isNotEmpty && _headerSampleCtrl.text.trim().isEmpty) {
            errors.add('Sample value for header variable {{1}} is required.');
          }
        }
      } else if (_headerType == 'IMAGE' ||
          _headerType == 'VIDEO' ||
          _headerType == 'DOCUMENT') {
        final url = _headerMediaCtrl.text.trim();
        if (url.isEmpty) {
          errors.add('$_headerType header media upload or URL is required.');
        } else if (!(url.startsWith('http://') ||
            url.startsWith('https://') ||
            url.startsWith('4::'))) {
          errors.add('Header media URL must start with http://, https://, or 4::.');
        }
      }

      if (RegExp(r'\{\{\d+\}\}').hasMatch(_footerCtrl.text)) {
        errors.add('Footer text cannot contain variables.');
      }

      for (var i = 0; i < _buttons.length; i++) {
        final b = _buttons[i];
        if (b.textCtrl.text.trim().isEmpty) {
          errors.add('Button #${i + 1} label is required.');
        }
        if (b.type == 'URL') {
          final url = b.urlCtrl.text.trim();
          if (!RegExp(r'^https?://.+').hasMatch(url)) {
            errors.add('Button "${b.textCtrl.text}" URL must start with http(s)://.');
          }
          if (RegExp(r'\{\{\d+\}\}').hasMatch(url) &&
              b.urlExampleCtrl.text.trim().isEmpty) {
            errors.add('URL example value required for button "${b.textCtrl.text}".');
          }
        } else if (b.type == 'PHONE_NUMBER' &&
            b.phoneCtrl.text.trim().isEmpty) {
          errors.add('Phone number required for Call button.');
        } else if (b.type == 'FLOW' && (b.flowId ?? '').isEmpty) {
          errors.add('Select a WhatsApp Flow for the Flow button.');
        }
      }
    }

    return errors;
  }

  TemplateUpsertParams _buildParams() {
    return TemplateUpsertParams(
      name: _nameCtrl.text,
      channel: _channel,
      category: _isWhatsApp ? _category : null,
      language: _langCtrl.text,
      body: _bodyCtrl.text,
      subject: _isEmail ? _subjectCtrl.text : null,
      variables: _variables
          .map(
            (v) => TemplateVariable(
              name: v.nameCtrl.text.trim(),
              type: 'text',
              sample: v.sampleCtrl.text.trim(),
            ),
          )
          .toList(),
      headerType: _isWhatsApp && _headerType != 'NONE' ? _headerType : null,
      headerText: _isWhatsApp && _headerType == 'TEXT'
          ? _headerTextCtrl.text
          : null,
      headerSample: _isWhatsApp && _headerType == 'TEXT'
          ? _headerSampleCtrl.text
          : null,
      headerMediaUrl: (_isWhatsApp &&
              (_headerType == 'IMAGE' ||
                  _headerType == 'VIDEO' ||
                  _headerType == 'DOCUMENT'))
          ? _headerMediaCtrl.text
          : null,
      footerText: _isWhatsApp ? _footerCtrl.text : null,
      buttons: _isWhatsApp ? _buttons.map((b) => b.toModel()).toList() : const [],
    );
  }

  MessageTemplate _buildPreviewModel() {
    final p = _buildParams();
    return MessageTemplate(
      id: widget.template?.id ?? 0,
      name: p.name.isEmpty ? 'template_preview' : p.name,
      channel: _channel,
      category: _isWhatsApp ? _category : '',
      language: p.language,
      status: widget.template?.status ?? 'draft',
      body: p.body,
      subject: p.subject,
      variables: p.variables,
      headerType: p.headerType,
      rawHeaderText: p.headerText,
      headerSample: p.headerSample,
      headerMediaUrl: p.headerMediaUrl,
      rawFooterText: p.footerText,
      buttons: p.buttons,
    );
  }

  Future<void> _save({required bool submitAfter}) async {
    final errors = _validate();
    if (errors.isNotEmpty) {
      showAppSnack(context, errors.first, isError: true);
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final repo = ref.read(templatesRepositoryProvider);
      final params = _buildParams();
      final saved = _isEdit
          ? await repo.updateTemplate(widget.template!.id, params)
          : await repo.createTemplate(params);

      if (submitAfter && _isWhatsApp) {
        await repo.submitTemplate(saved.id);
      }

      if (!mounted) return;
      showAppSnack(
        context,
        submitAfter
            ? 'Template saved & submitted to Meta for review'
            : (_isEdit ? 'Template updated' : 'Template saved as draft'),
      );
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      showAppSnack(
        context,
        e is ApiException ? e.message : 'Failed to save template',
        isError: true,
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final errors = _validate();
    final accent = AppColors.accent(context);
    final headerHasVar = _headerType == 'TEXT' &&
        RegExp(r'\{\{1\}\}').hasMatch(_headerTextCtrl.text);

    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        backgroundColor: AppColors.surface(context),
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          _isEdit ? 'Edit Template' : 'Create Template',
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: _showLivePreview ? 'Hide preview' : 'Show preview',
            icon: Icon(
              _showLivePreview
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              color: accent,
            ),
            onPressed: () => setState(() => _showLivePreview = !_showLivePreview),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_showLivePreview)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xs,
              ),
              child: WhatsAppTemplatePreview(
                template: _buildPreviewModel(),
                initiallyExpandedParams: false,
              ),
            ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                // 1. Basics
                AppCard(
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Template Basics',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),

                      DropdownButtonFormField<String>(
                        initialValue: _channel,
                        decoration: const InputDecoration(
                          labelText: 'Channel',
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'whatsapp',
                            child: Text('WhatsApp'),
                          ),
                          DropdownMenuItem(
                            value: 'instagram',
                            child: Text('Instagram'),
                          ),
                          DropdownMenuItem(value: 'email', child: Text('Email')),
                          DropdownMenuItem(value: 'sms', child: Text('SMS')),
                        ],
                        onChanged: _isEdit
                            ? null
                            : (val) {
                                if (val != null) setState(() => _channel = val);
                              },
                      ),

                      const SizedBox(height: AppSpacing.md),
                      TextField(
                        controller: _nameCtrl,
                        onChanged: (val) {
                          if (!_isWhatsApp) return;
                          final norm =
                              TemplateUpsertParams.normalizeWhatsAppName(val);
                          if (norm != val) {
                            _nameCtrl.value = TextEditingValue(
                              text: norm,
                              selection:
                                  TextSelection.collapsed(offset: norm.length),
                            );
                          }
                          setState(() {});
                        },
                        decoration: InputDecoration(
                          labelText: 'Template Name *',
                          hintText: _isWhatsApp
                              ? 'order_confirmation'
                              : 'Welcome follow-up',
                          helperText: _isWhatsApp
                              ? 'Lowercase letters, numbers, and underscores only.'
                              : null,
                        ),
                      ),

                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          if (_isWhatsApp) ...[
                            Expanded(
                              flex: 2,
                              child: DropdownButtonFormField<String>(
                                initialValue: _category,
                                decoration: const InputDecoration(
                                  labelText: 'Category',
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'MARKETING',
                                    child: Text('Marketing'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'UTILITY',
                                    child: Text('Utility'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'AUTHENTICATION',
                                    child: Text('Authentication'),
                                  ),
                                ],
                                onChanged: (val) {
                                  if (val != null) {
                                    setState(() => _category = val);
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                          ],
                          Expanded(
                            child: TextField(
                              controller: _langCtrl,
                              decoration: const InputDecoration(
                                labelText: 'Language *',
                                hintText: 'en',
                              ),
                            ),
                          ),
                        ],
                      ),

                      if (_isEmail) ...[
                        const SizedBox(height: AppSpacing.md),
                        TextField(
                          controller: _subjectCtrl,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            labelText: 'Email Subject *',
                            hintText: 'Your order update',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // 2. Header (WhatsApp only)
                if (_isWhatsApp)
                  AppCard(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Header (Optional)',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: ['NONE', 'TEXT', 'IMAGE', 'VIDEO', 'DOCUMENT']
                              .map(
                                (type) => ChoiceChip(
                                  label: Text(type),
                                  selected: _headerType == type,
                                  onSelected: (_) =>
                                      setState(() => _headerType = type),
                                ),
                              )
                              .toList(),
                        ),
                        if (_headerType == 'TEXT') ...[
                          const SizedBox(height: AppSpacing.md),
                          TextField(
                            controller: _headerTextCtrl,
                            maxLength: 60,
                            onChanged: (_) => setState(() {}),
                            decoration: const InputDecoration(
                              labelText: 'Header Text',
                              hintText: 'Order {{1}} confirmed',
                              helperText: 'Optional single variable {{1}} allowed.',
                            ),
                          ),
                          if (headerHasVar) ...[
                            const SizedBox(height: AppSpacing.sm),
                            TextField(
                              controller: _headerSampleCtrl,
                              onChanged: (_) => setState(() {}),
                              decoration: const InputDecoration(
                                labelText: 'Header {{1}} Sample Value *',
                                hintText: '#ORD-1024',
                              ),
                            ),
                          ],
                        ] else if (_headerType != 'NONE') ...[
                          const SizedBox(height: AppSpacing.md),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _headerMediaCtrl,
                                  onChanged: (_) => setState(() {}),
                                  decoration: InputDecoration(
                                    labelText: '$_headerType Media URL *',
                                    hintText: 'https://... or upload',
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.sm),
                              FilledButton.tonalIcon(
                                onPressed: _isUploadingMedia
                                    ? null
                                    : _pickAndUploadHeaderMedia,
                                icon: _isUploadingMedia
                                    ? const SizedBox(
                                        width: 14,
                                        height: 14,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.upload_file_rounded),
                                label: const Text('Upload'),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),

                // 3. Body & Variables
                AppCard(
                  margin: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Message Body *',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: _insertNextVariable,
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: const Text('Add variable'),
                          ),
                        ],
                      ),
                      TextField(
                        controller: _bodyCtrl,
                        maxLines: 6,
                        maxLength: _isWhatsApp ? 1024 : null,
                        onChanged: (_) {
                          _syncVariablesFromBody();
                          setState(() {});
                        },
                        decoration: const InputDecoration(
                          hintText:
                              'Hi {{1}}, your appointment is scheduled for {{2}}.',
                        ),
                      ),
                      if (_variables.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.md),
                        const Text(
                          'Variable Samples',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        ..._variables.map(
                          (v) => Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                            child: Row(
                              children: [
                                Container(
                                  width: 48,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 8),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.slate100,
                                    borderRadius:
                                        BorderRadius.circular(AppRadius.sm),
                                  ),
                                  child: Text(
                                    '{{${v.index}}}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                      color: AppColors.slate700,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: TextField(
                                    controller: v.nameCtrl,
                                    onChanged: (_) => setState(() {}),
                                    decoration: const InputDecoration(
                                      labelText: 'Field name',
                                      isDense: true,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                Expanded(
                                  child: TextField(
                                    controller: v.sampleCtrl,
                                    onChanged: (_) => setState(() {}),
                                    decoration: const InputDecoration(
                                      labelText: 'Sample *',
                                      isDense: true,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // 4. Footer & Buttons (WhatsApp only)
                if (_isWhatsApp) ...[
                  AppCard(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Footer (Optional)',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        TextField(
                          controller: _footerCtrl,
                          maxLength: 60,
                          onChanged: (_) => setState(() {}),
                          decoration: const InputDecoration(
                            hintText: 'Reply STOP to unsubscribe',
                          ),
                        ),
                      ],
                    ),
                  ),

                  AppCard(
                    margin: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Buttons (${_buttons.length}/10)',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            PopupMenuButton<String>(
                              icon: Icon(Icons.add_circle_outline, color: accent),
                              tooltip: 'Add button',
                              onSelected: _addButton,
                              itemBuilder: (_) => _category == 'AUTHENTICATION'
                                  ? const [
                                      PopupMenuItem(
                                        value: 'COPY_CODE',
                                        child: Text('Copy code (OTP)'),
                                      ),
                                    ]
                                  : const [
                                      PopupMenuItem(
                                        value: 'QUICK_REPLY',
                                        child: Text('Quick reply'),
                                      ),
                                      PopupMenuItem(
                                        value: 'URL',
                                        child: Text('Visit website (URL)'),
                                      ),
                                      PopupMenuItem(
                                        value: 'PHONE_NUMBER',
                                        child: Text('Call phone number'),
                                      ),
                                      PopupMenuItem(
                                        value: 'COPY_CODE',
                                        child: Text('Copy code'),
                                      ),
                                      PopupMenuItem(
                                        value: 'FLOW',
                                        child: Text('Open WhatsApp Flow'),
                                      ),
                                    ],
                            ),
                          ],
                        ),
                        if (_buttons.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Text(
                              'Tap + to add interactive Quick Reply, URL, Phone, Copy Code, or Flow buttons.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.subtitle(context),
                              ),
                            ),
                          ),
                        ...List.generate(_buttons.length, (i) {
                          final b = _buttons[i];
                          return _ButtonEditorTile(
                            button: b,
                            index: i,
                            flows: _flows,
                            loadingFlows: _loadingFlows,
                            onChanged: () => setState(() {}),
                            onDelete: () {
                              setState(() {
                                _buttons.removeAt(i).dispose();
                              });
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ],

                // Validation Hints
                if (errors.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.warning50,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.warning200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Before saving:',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.warning700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        ...errors.take(3).map(
                              (e) => Text(
                                '• $e',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.warning700,
                                ),
                              ),
                            ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // Footer Actions
          Container(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: AppColors.surface(context),
              border: Border(top: BorderSide(color: AppColors.border(context))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: _isEdit ? 'Save Changes' : 'Save Draft',
                    variant: _isWhatsApp
                        ? AppButtonVariant.outline
                        : AppButtonVariant.primary,
                    onPressed:
                        _isSubmitting ? null : () => _save(submitAfter: false),
                  ),
                ),
                if (_isWhatsApp) ...[
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: AppButton(
                      label: _isSubmitting ? 'Saving...' : 'Save & Submit',
                      icon: Icons.send_rounded,
                      onPressed:
                          _isSubmitting ? null : () => _save(submitAfter: true),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ButtonEditorTile extends StatelessWidget {
  final _EditableButton button;
  final int index;
  final List<WhatsappFlowOption> flows;
  final bool loadingFlows;
  final VoidCallback onChanged;
  final VoidCallback onDelete;

  const _ButtonEditorTile({
    required this.button,
    required this.index,
    required this.flows,
    required this.loadingFlows,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final matchingFlow = flows
        .where((f) => f.id == (button.flowId ?? ''))
        .cast<WhatsappFlowOption?>()
        .firstWhere((_) => true, orElse: () => null);
    final screens = matchingFlow?.screens ?? const <WhatsappFlowScreenOption>[];

    return Container(
      margin: const EdgeInsets.only(top: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.border(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppBadge(label: button.type),
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.close_rounded,
                  size: 18,
                  color: AppColors.danger700,
                ),
                onPressed: onDelete,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: button.textCtrl,
            maxLength: 25,
            onChanged: (_) => onChanged(),
            decoration: const InputDecoration(
              labelText: 'Button Label *',
              isDense: true,
            ),
          ),
          if (button.type == 'URL') ...[
            const SizedBox(height: AppSpacing.xs),
            TextField(
              controller: button.urlCtrl,
              onChanged: (_) => onChanged(),
              decoration: const InputDecoration(
                labelText: 'Website URL *',
                hintText: 'https://example.com/offer/{{1}}',
                isDense: true,
              ),
            ),
            if (RegExp(r'\{\{\d+\}\}').hasMatch(button.urlCtrl.text)) ...[
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: button.urlExampleCtrl,
                onChanged: (_) => onChanged(),
                decoration: const InputDecoration(
                  labelText: 'Dynamic URL Sample *',
                  hintText: 'SAVE20',
                  isDense: true,
                ),
              ),
            ],
          ] else if (button.type == 'PHONE_NUMBER') ...[
            const SizedBox(height: AppSpacing.xs),
            TextField(
              controller: button.phoneCtrl,
              keyboardType: TextInputType.phone,
              onChanged: (_) => onChanged(),
              decoration: const InputDecoration(
                labelText: 'Phone Number *',
                hintText: '+919876543210',
                isDense: true,
              ),
            ),
          ] else if (button.type == 'COPY_CODE') ...[
            const SizedBox(height: AppSpacing.xs),
            TextField(
              controller: button.copyCodeCtrl,
              onChanged: (_) => onChanged(),
              decoration: const InputDecoration(
                labelText: 'Sample Code',
                hintText: 'SAVE20',
                isDense: true,
              ),
            ),
          ] else if (button.type == 'FLOW') ...[
            const SizedBox(height: AppSpacing.xs),
            if (loadingFlows)
              const LinearProgressIndicator()
            else if (flows.isNotEmpty)
              DropdownButtonFormField<String>(
                initialValue:
                    flows.any((f) => f.id == button.flowId) ? button.flowId : null,
                decoration: const InputDecoration(
                  labelText: 'WhatsApp Flow *',
                  isDense: true,
                ),
                items: flows
                    .map(
                      (f) => DropdownMenuItem<String>(
                        value: f.id,
                        child: Text('${f.name} (${f.status})'),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  button.flowId = val;
                  onChanged();
                },
              ),
            const SizedBox(height: AppSpacing.sm),
            if (screens.isNotEmpty)
              DropdownButtonFormField<String>(
                initialValue: screens.any(
                        (s) => s.id == button.navigateScreenCtrl.text)
                    ? button.navigateScreenCtrl.text
                    : null,
                decoration: const InputDecoration(
                  labelText: 'Entry Screen',
                  isDense: true,
                ),
                items: screens
                    .map(
                      (s) => DropdownMenuItem<String>(
                        value: s.id,
                        child: Text(
                          s.title.isNotEmpty ? '${s.title} (${s.id})' : s.id,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    button.navigateScreenCtrl.text = val;
                    onChanged();
                  }
                },
              )
            else
              TextField(
                controller: button.navigateScreenCtrl,
                onChanged: (_) => onChanged(),
                decoration: const InputDecoration(
                  labelText: 'Entry Screen ID',
                  hintText: 'WELCOME',
                  isDense: true,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
