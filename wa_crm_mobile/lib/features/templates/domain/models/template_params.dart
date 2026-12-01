import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

class TemplateSyncResult {
  final int imported;
  final int updated;
  final int skipped;

  const TemplateSyncResult({
    this.imported = 0,
    this.updated = 0,
    this.skipped = 0,
  });

  factory TemplateSyncResult.fromJson(Map<String, dynamic> json) {
    return TemplateSyncResult(
      imported: asInt(json['imported']),
      updated: asInt(json['updated']),
      skipped: asInt(json['skipped']),
    );
  }

  String get summaryMessage {
    final parts = ['$imported imported', '$updated updated'];
    if (skipped > 0) parts.add('$skipped skipped');
    return 'Synced with Meta — ${parts.join(', ')}.';
  }
}

class TemplateMediaUploadResult {
  final String url;
  final String? fileName;
  final int bytes;

  const TemplateMediaUploadResult({
    required this.url,
    this.fileName,
    this.bytes = 0,
  });

  factory TemplateMediaUploadResult.fromJson(Map<String, dynamic> json) {
    return TemplateMediaUploadResult(
      url: asString(json['url']),
      fileName: asStringOrNull(json['file_name'] ?? json['filename']),
      bytes: asInt(json['bytes']),
    );
  }
}

class WhatsappFlowScreenOption {
  final String id;
  final String title;

  const WhatsappFlowScreenOption({
    required this.id,
    this.title = '',
  });

  factory WhatsappFlowScreenOption.fromJson(Map<String, dynamic> json) {
    final id = asString(json['id']);
    return WhatsappFlowScreenOption(
      id: id,
      title: asString(json['title'], id),
    );
  }
}

class WhatsappFlowOption {
  final String id;
  final String? externalFlowId;
  final String name;
  final String status;
  final List<WhatsappFlowScreenOption> screens;

  const WhatsappFlowOption({
    required this.id,
    this.externalFlowId,
    required this.name,
    this.status = 'DRAFT',
    this.screens = const [],
  });

  factory WhatsappFlowOption.fromJson(Map<String, dynamic> json) {
    final rawScreens = json['screens'];
    final screens = <WhatsappFlowScreenOption>[];
    if (rawScreens is List) {
      for (final s in rawScreens) {
        if (s is Map) {
          screens.add(
            WhatsappFlowScreenOption.fromJson(Map<String, dynamic>.from(s)),
          );
        }
      }
    }
    return WhatsappFlowOption(
      id: asString(json['id']),
      externalFlowId: asStringOrNull(json['external_flow_id']),
      name: asString(json['name']),
      status: asString(json['status'], 'DRAFT'),
      screens: screens,
    );
  }

  bool get isSelectable {
    final s = status.toLowerCase();
    return s != 'deprecated' && s != 'blocked';
  }
}

class TemplateUpsertParams {
  final String name;
  final String channel;
  final String? category;
  final String language;
  final String body;
  final String? subject;
  final List<TemplateVariable> variables;
  final String? headerType;
  final String? headerText;
  final String? headerSample;
  final String? headerMediaUrl;
  final String? footerText;
  final List<TemplateButton> buttons;

  const TemplateUpsertParams({
    required this.name,
    this.channel = 'whatsapp',
    this.category = 'MARKETING',
    this.language = 'en',
    required this.body,
    this.subject,
    this.variables = const [],
    this.headerType,
    this.headerText,
    this.headerSample,
    this.headerMediaUrl,
    this.footerText,
    this.buttons = const [],
  });

  /// Normalizes WhatsApp template names per Meta rules: lowercase `[a-z0-9_]`.
  static String normalizeWhatsAppName(String raw) {
    var s = raw.toLowerCase().trim();
    s = s.replaceAll(RegExp(r'\s+'), '_');
    s = s.replaceAll(RegExp(r'[^a-z0-9_]'), '');
    s = s.replaceAll(RegExp(r'_+'), '_');
    if (s.length > 512) s = s.substring(0, 512);
    return s;
  }

  Map<String, dynamic> _sharedPayload() {
    final isWa = channel.toLowerCase() == 'whatsapp';
    final isEmail = channel.toLowerCase() == 'email';
    final ht = isWa && (headerType ?? '').isNotEmpty && headerType != 'NONE'
        ? headerType!.toUpperCase()
        : null;

    return {
      'name': isWa ? normalizeWhatsAppName(name) : name.trim(),
      'category': isWa ? (category ?? 'MARKETING').toUpperCase() : null,
      'language': language.trim().isEmpty ? 'en' : language.trim(),
      'body': body,
      'subject': isEmail ? (subject ?? '').trim() : null,
      'variables': variables
          .map((v) => {
                'name': v.name.trim(),
                'type': v.type,
                'sample': (v.sample ?? '').trim(),
              })
          .toList(),
      'header_type': ht,
      'header_text': ht == 'TEXT' ? (headerText ?? '').trim() : null,
      'header_sample': (ht == 'TEXT' && (headerSample ?? '').trim().isNotEmpty)
          ? headerSample!.trim()
          : null,
      'header_media_url':
          (ht == 'IMAGE' || ht == 'VIDEO' || ht == 'DOCUMENT')
              ? (headerMediaUrl ?? '').trim()
              : null,
      'footer_text': isWa && (footerText ?? '').trim().isNotEmpty
          ? footerText!.trim()
          : null,
      'buttons': isWa ? buttons.map((b) => b.toPayload()).toList() : const [],
    };
  }

  Map<String, dynamic> toCreatePayload() {
    return {
      'channel': channel.toLowerCase(),
      ..._sharedPayload(),
    };
  }

  /// PATCH `/templates/:id` omits `channel` matching the live web editor contract.
  Map<String, dynamic> toUpdatePayload() => _sharedPayload();
}
