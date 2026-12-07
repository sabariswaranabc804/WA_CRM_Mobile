import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/template_editor_controller.dart';
import 'package:wa_crm_mobile/features/templates/presentation/widgets/whatsapp_template_preview.dart';
import 'package:wa_crm_mobile/shared/widgets/widgets.dart';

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

  final List<EditableTemplateVariable> _variables = [];
  final List<EditableTemplateButton> _buttons = [];

  TemplateEditorState get _editorState =>
      ref.read(templateEditorControllerProvider);
  TemplateEditorController get _controller =>
      ref.read(templateEditorControllerProvider.notifier);

  String get _channel => _editorState.channel;
  String get _category => _editorState.category;
  String get _headerType => _editorState.headerType;
  bool get _showLivePreview => _editorState.showLivePreview;
  bool get _isUploadingMedia => _editorState.isUploadingMedia;
  bool get _isSubmitting => _editorState.isSubmitting;
  List<WhatsappFlowOption> get _flows => _editorState.flows;
  bool get _loadingFlows => _editorState.loadingFlows;

  bool get _isEdit => widget.template != null;
  bool get _isWhatsApp => _channel == 'whatsapp';
  bool get _isEmail => _channel == 'email';

  @override
  void initState() {
    super.initState();
    final t = widget.template;
    if (t != null) {
      Future.microtask(() => _controller.initFromTemplate(t));
      _nameCtrl.text = t.name;
      _langCtrl.text = t.language.isNotEmpty ? t.language : 'en';
      _subjectCtrl.text = t.subject ?? '';
      _headerTextCtrl.text = t.headerText;
      _headerSampleCtrl.text = t.headerSample ?? '';
      _headerMediaCtrl.text = t.headerMediaUrl ?? '';
      _bodyCtrl.text = t.bodyText;
      _footerCtrl.text = t.footerText;
      for (final b in t.effectiveButtons) {
        _buttons.add(EditableTemplateButton.fromModel(b));
      }
      _syncVariablesFromBody(initialMeta: t.variables);
    }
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

  void _syncVariablesFromBody({List<TemplateVariable>? initialMeta}) {
    _controller.syncVariablesFromBody(
      bodyText: _bodyCtrl.text,
      variables: _variables,
      initialMeta: initialMeta,
    );
  }

  void _insertNextVariable() {
    final indices = _controller.extractBodyIndices(_bodyCtrl.text);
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
    final result = await _controller.pickAndUploadHeaderMedia(_headerType);
    if (!mounted) return;
    if (result != null) {
      _headerMediaCtrl.text = result.url;
      showAppSnack(context, 'Uploaded ${result.fileName}');
    } else if (_editorState.errorMessage != null) {
      showAppSnack(context, _editorState.errorMessage!, isError: true);
    }
  }

  void _addButton(String type) {
    final error = _controller.validateAddButton(type, _buttons);
    if (error != null) {
      showAppSnack(context, error, isError: true);
      return;
    }
    setState(() {
      _buttons.add(
        EditableTemplateButton(
          type: type,
          text: type == 'COPY_CODE' ? 'Copy code' : '',
          flowId: type == 'FLOW' && _flows.isNotEmpty ? _flows.first.id : null,
        ),
      );
    });
  }

  List<String> _validate() => _controller.validateForm(
        name: _nameCtrl.text,
        channel: _channel,
        language: _langCtrl.text,
        subject: _subjectCtrl.text,
        body: _bodyCtrl.text,
        headerType: _headerType,
        headerText: _headerTextCtrl.text,
        headerSample: _headerSampleCtrl.text,
        headerMediaUrl: _headerMediaCtrl.text,
        footerText: _footerCtrl.text,
        variables: _variables,
        buttons: _buttons,
      );

  TemplateUpsertParams _buildParams() => _controller.buildParams(
        name: _nameCtrl.text,
        channel: _channel,
        category: _category,
        language: _langCtrl.text,
        body: _bodyCtrl.text,
        subject: _subjectCtrl.text,
        headerType: _headerType,
        headerText: _headerTextCtrl.text,
        headerSample: _headerSampleCtrl.text,
        headerMediaUrl: _headerMediaCtrl.text,
        footerText: _footerCtrl.text,
        variables: _variables,
        buttons: _buttons,
      );

  MessageTemplate _buildPreviewModel() => _controller.buildPreviewModel(
        existingTemplate: widget.template,
        params: _buildParams(),
        channel: _channel,
        category: _category,
      );

  Future<void> _save({required bool submitAfter}) async {
    final errors = _validate();
    if (errors.isNotEmpty) {
      showAppSnack(context, errors.first, isError: true);
      return;
    }

    final params = _buildParams();
    final saved = await _controller.saveTemplate(
      editingTemplateId: _isEdit ? widget.template!.id : null,
      params: params,
      submitAfter: submitAfter,
      isWhatsApp: _isWhatsApp,
    );
    if (!mounted) return;
    if (saved != null) {
      showAppSnack(
        context,
        submitAfter
            ? 'Template saved & submitted to Meta for review'
            : (_isEdit ? 'Template updated' : 'Template saved as draft'),
      );
      Navigator.of(context).pop(true);
    } else if (_editorState.errorMessage != null) {
      showAppSnack(context, _editorState.errorMessage!, isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(templateEditorControllerProvider);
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
            onPressed: _controller.toggleLivePreview,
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
                                if (val != null) _controller.setChannel(val);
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
                                    _controller.setCategory(val);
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
                                      _controller.setHeaderType(type),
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
  final EditableTemplateButton button;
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
