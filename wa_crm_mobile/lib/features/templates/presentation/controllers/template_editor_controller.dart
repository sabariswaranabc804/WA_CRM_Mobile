import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template_params.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/state/template_editor_form_models.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/state/template_editor_state.dart';

export 'package:wa_crm_mobile/features/templates/presentation/controllers/state/template_editor_form_models.dart';
export 'package:wa_crm_mobile/features/templates/presentation/controllers/state/template_editor_state.dart';

class TemplateEditorController extends Notifier<TemplateEditorState> {
  TemplatesRepository get _repo => ref.read(templatesRepositoryProvider);

  @override
  TemplateEditorState build() {
    Future.microtask(() => loadFlows());
    return const TemplateEditorState(loadingFlows: true);
  }

  void initFromTemplate(MessageTemplate? t) {
    if (t == null) return;
    state = state.copyWith(
      channel: t.normalizedChannel,
      category: t.category.isNotEmpty ? t.category.toUpperCase() : 'MARKETING',
      headerType: t.effectiveHeaderType ?? 'NONE',
    );
  }

  void setChannel(String channel) {
    state = state.copyWith(channel: channel);
  }

  void setCategory(String category) {
    state = state.copyWith(category: category);
  }

  void setHeaderType(String headerType) {
    state = state.copyWith(headerType: headerType);
  }

  void toggleLivePreview() {
    state = state.copyWith(showLivePreview: !state.showLivePreview);
  }

  Future<void> loadFlows() async {
    state = state.copyWith(loadingFlows: true);
    try {
      final items = await _repo.listWhatsappFlows();
      state = state.copyWith(flows: items, loadingFlows: false);
    } catch (_) {
      state = state.copyWith(loadingFlows: false);
    }
  }

  Future<({String url, String fileName})?> pickAndUploadHeaderMedia(
    String headerType,
  ) async {
    final extensions = switch (headerType) {
      'IMAGE' => ['jpg', 'jpeg', 'png'],
      'VIDEO' => ['mp4', '3gp'],
      'DOCUMENT' => ['pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'txt'],
      _ => <String>[],
    };

    final picked = await FilePicker.pickFile(
      type: extensions.isEmpty ? FileType.any : FileType.custom,
      allowedExtensions: extensions.isEmpty ? null : extensions,
    );
    if (picked == null || picked.path == null || picked.path!.isEmpty) {
      return null;
    }

    state = state.copyWith(isUploadingMedia: true, clearError: true);
    try {
      final uploaded = await _repo.uploadHeaderMedia(
        headerType: headerType,
        fileName: picked.name,
        filePath: picked.path,
      );
      return (url: uploaded.url, fileName: picked.name);
    } catch (e) {
      state = state.copyWith(
        errorMessage: e is ApiException ? e.message : 'Media upload failed',
      );
      return null;
    } finally {
      state = state.copyWith(isUploadingMedia: false);
    }
  }

  Future<MessageTemplate?> saveTemplate({
    int? editingTemplateId,
    required TemplateUpsertParams params,
    required bool submitAfter,
    required bool isWhatsApp,
  }) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final saved = editingTemplateId != null
          ? await _repo.updateTemplate(editingTemplateId, params)
          : await _repo.createTemplate(params);
      if (submitAfter && isWhatsApp) {
        await _repo.submitTemplate(saved.id);
      }
      return saved;
    } catch (e) {
      state = state.copyWith(
        errorMessage: e is ApiException ? e.message : 'Failed to save template',
      );
      return null;
    } finally {
      state = state.copyWith(isSubmitting: false);
    }
  }

  List<int> extractBodyIndices(String text) {
    final set = <int>{};
    for (final m in RegExp(r'\{\{(\d+)\}\}').allMatches(text)) {
      final n = int.tryParse(m.group(1) ?? '');
      if (n != null && n > 0) set.add(n);
    }
    final list = set.toList()..sort();
    return list;
  }

  void syncVariablesFromBody({
    required String bodyText,
    required List<EditableTemplateVariable> variables,
    List<TemplateVariable>? initialMeta,
  }) {
    final indices = extractBodyIndices(bodyText);
    final existingByIndex = <int, EditableTemplateVariable>{
      for (final v in variables) v.index: v,
    };

    final next = <EditableTemplateVariable>[];
    for (final idx in indices) {
      if (existingByIndex.containsKey(idx)) {
        next.add(existingByIndex.remove(idx)!);
      } else {
        final meta = (initialMeta != null && idx - 1 < initialMeta.length)
            ? initialMeta[idx - 1]
            : null;
        next.add(
          EditableTemplateVariable(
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

    variables
      ..clear()
      ..addAll(next);
  }

  String? validateAddButton(
    String type,
    List<EditableTemplateButton> buttons,
  ) {
    if (buttons.length >= 10) {
      return 'Maximum 10 buttons allowed';
    }
    if (type == 'URL' && buttons.where((b) => b.type == 'URL').length >= 2) {
      return 'Maximum 2 URL buttons allowed';
    }
    if ((type == 'PHONE_NUMBER' || type == 'COPY_CODE' || type == 'FLOW') &&
        buttons.any((b) => b.type == type)) {
      return 'Only 1 $type button allowed';
    }
    return null;
  }

  List<String> validateForm({
    required String name,
    required String channel,
    required String language,
    required String subject,
    required String body,
    required String headerType,
    required String headerText,
    required String headerSample,
    required String headerMediaUrl,
    required String footerText,
    required List<EditableTemplateVariable> variables,
    required List<EditableTemplateButton> buttons,
  }) {
    final isWhatsApp = channel == 'whatsapp';
    final isEmail = channel == 'email';
    final errors = <String>[];

    final normalizedName = isWhatsApp
        ? TemplateUpsertParams.normalizeWhatsAppName(name)
        : name.trim();
    if (normalizedName.isEmpty) errors.add('Template name is required.');
    if (language.trim().isEmpty) errors.add('Language code is required.');
    if (isEmail && subject.trim().isEmpty) {
      errors.add('Email subject is required.');
    }
    if (body.trim().isEmpty) errors.add('Body content is required.');

    final indices = extractBodyIndices(body);
    for (var i = 0; i < indices.length; i++) {
      if (indices[i] != i + 1) {
        errors.add('Body variables must be sequential starting at {{1}}.');
        break;
      }
    }

    for (final v in variables) {
      if (v.nameCtrl.text.trim().isEmpty) {
        errors.add('Variable {{${v.index}}} field name cannot be empty.');
      }
      if (isWhatsApp && v.sampleCtrl.text.trim().isEmpty) {
        errors.add('Sample value for {{${v.index}}} is required.');
      }
    }

    if (isWhatsApp) {
      if (headerType == 'TEXT') {
        final ht = headerText.trim();
        if (ht.isEmpty) {
          errors.add('Text header content cannot be empty.');
        } else {
          final matches = RegExp(r'\{\{(\d+)\}\}').allMatches(ht).toList();
          if (matches.length > 1 ||
              (matches.length == 1 && matches.first.group(1) != '1')) {
            errors.add('Header text supports at most one variable: {{1}}.');
          }
          if (matches.isNotEmpty && headerSample.trim().isEmpty) {
            errors.add('Sample value for header variable {{1}} is required.');
          }
        }
      } else if (headerType == 'IMAGE' ||
          headerType == 'VIDEO' ||
          headerType == 'DOCUMENT') {
        final url = headerMediaUrl.trim();
        if (url.isEmpty) {
          errors.add('$headerType header media upload or URL is required.');
        } else if (!(url.startsWith('http://') ||
            url.startsWith('https://') ||
            url.startsWith('4::'))) {
          errors.add('Header media URL must start with http://, https://, or 4::.');
        }
      }

      if (RegExp(r'\{\{\d+\}\}').hasMatch(footerText)) {
        errors.add('Footer text cannot contain variables.');
      }

      for (var i = 0; i < buttons.length; i++) {
        final b = buttons[i];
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

  TemplateUpsertParams buildParams({
    required String name,
    required String channel,
    required String category,
    required String language,
    required String body,
    required String subject,
    required String headerType,
    required String headerText,
    required String headerSample,
    required String headerMediaUrl,
    required String footerText,
    required List<EditableTemplateVariable> variables,
    required List<EditableTemplateButton> buttons,
  }) {
    final isWhatsApp = channel == 'whatsapp';
    final isEmail = channel == 'email';
    return TemplateUpsertParams(
      name: name,
      channel: channel,
      category: isWhatsApp ? category : null,
      language: language,
      body: body,
      subject: isEmail ? subject : null,
      variables: variables
          .map(
            (v) => TemplateVariable(
              name: v.nameCtrl.text.trim(),
              type: 'text',
              sample: v.sampleCtrl.text.trim(),
            ),
          )
          .toList(),
      headerType: isWhatsApp && headerType != 'NONE' ? headerType : null,
      headerText: isWhatsApp && headerType == 'TEXT' ? headerText : null,
      headerSample: isWhatsApp && headerType == 'TEXT' ? headerSample : null,
      headerMediaUrl: (isWhatsApp &&
              (headerType == 'IMAGE' ||
                  headerType == 'VIDEO' ||
                  headerType == 'DOCUMENT'))
          ? headerMediaUrl
          : null,
      footerText: isWhatsApp ? footerText : null,
      buttons: isWhatsApp ? buttons.map((b) => b.toModel()).toList() : const [],
    );
  }

  MessageTemplate buildPreviewModel({
    required MessageTemplate? existingTemplate,
    required TemplateUpsertParams params,
    required String channel,
    required String category,
  }) {
    final isWhatsApp = channel == 'whatsapp';
    return MessageTemplate(
      id: existingTemplate?.id ?? 0,
      name: params.name.isEmpty ? 'template_preview' : params.name,
      channel: channel,
      category: isWhatsApp ? category : '',
      language: params.language,
      status: existingTemplate?.status ?? 'draft',
      body: params.body,
      subject: params.subject,
      variables: params.variables,
      headerType: params.headerType,
      rawHeaderText: params.headerText,
      headerSample: params.headerSample,
      headerMediaUrl: params.headerMediaUrl,
      rawFooterText: params.footerText,
      buttons: params.buttons,
    );
  }
}

final templateEditorControllerProvider = NotifierProvider.autoDispose<
    TemplateEditorController, TemplateEditorState>(
  TemplateEditorController.new,
);
