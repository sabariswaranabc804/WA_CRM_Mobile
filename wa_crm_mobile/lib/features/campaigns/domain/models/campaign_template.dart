import 'package:wa_crm_mobile/core/utils/json_utils.dart';

/// Represents a variable metadata entry from GET /templates?channel=whatsapp&status=approved.
class CampaignTemplateVariable {
  final String name;
  final String type;
  final String? sample;

  const CampaignTemplateVariable({
    required this.name,
    this.type = 'text',
    this.sample,
  });

  factory CampaignTemplateVariable.fromJson(Map<String, dynamic> json) {
    return CampaignTemplateVariable(
      name: json['name']?.toString() ?? '',
      type: json['type']?.toString() ?? 'text',
      sample: json['sample']?.toString(),
    );
  }
}

/// Lightweight template model supporting both the live flat `/templates` JSON
/// and legacy `components`-based template payloads.
class CampaignTemplateOption {
  final int id;
  final String name;
  final String channel;
  final String category;
  final String language;
  final String status;
  final String body;
  final List<CampaignTemplateVariable> variables;
  final String? headerType;
  final String? headerText;
  final String? headerMediaUrl;
  final String? footerText;
  final List<Map<String, dynamic>> buttons;

  const CampaignTemplateOption({
    required this.id,
    required this.name,
    this.channel = 'whatsapp',
    this.category = 'UTILITY',
    this.language = 'en',
    this.status = 'approved',
    this.body = '',
    this.variables = const [],
    this.headerType,
    this.headerText,
    this.headerMediaUrl,
    this.footerText,
    this.buttons = const [],
  });

  factory CampaignTemplateOption.fromJson(Map<String, dynamic> json) {
    var body = json['body']?.toString() ?? '';
    var headerType = json['header_type']?.toString();
    var headerText = json['header_text']?.toString();
    var footerText = json['footer_text']?.toString();
    final rawButtons = json['buttons'];
    final buttons = <Map<String, dynamic>>[];

    if (rawButtons is List) {
      for (final b in rawButtons) {
        if (b is Map) {
          buttons.add(Map<String, dynamic>.from(b));
        }
      }
    }

    // Legacy components fallback
    final rawComponents = json['components'];
    if (rawComponents is List) {
      for (final comp in rawComponents) {
        if (comp is! Map) continue;
        final type = (comp['type'] ?? '').toString().toUpperCase();
        if (type == 'BODY' && body.isEmpty) {
          body = comp['text']?.toString() ?? '';
        } else if (type == 'HEADER') {
          headerType ??= comp['format']?.toString();
          headerText ??= comp['text']?.toString();
        } else if (type == 'FOOTER') {
          footerText ??= comp['text']?.toString();
        } else if (type == 'BUTTONS' && buttons.isEmpty) {
          final compButtons = comp['buttons'];
          if (compButtons is List) {
            for (final b in compButtons) {
              if (b is Map) buttons.add(Map<String, dynamic>.from(b));
            }
          }
        }
      }
    }

    final rawVars = json['variables'];
    final vars = <CampaignTemplateVariable>[];
    if (rawVars is List) {
      for (final v in rawVars) {
        if (v is Map) {
          vars.add(
            CampaignTemplateVariable.fromJson(Map<String, dynamic>.from(v)),
          );
        } else if (v != null) {
          vars.add(CampaignTemplateVariable(name: v.toString()));
        }
      }
    }

    return CampaignTemplateOption(
      id: asInt(json['id']),
      name: json['name']?.toString() ?? '',
      channel: json['channel']?.toString() ?? 'whatsapp',
      category: json['category']?.toString() ?? 'UTILITY',
      language: json['language']?.toString() ?? 'en',
      status: json['status']?.toString() ?? 'approved',
      body: body,
      variables: vars,
      headerType: headerType,
      headerText: headerText,
      headerMediaUrl: json['header_media_url']?.toString(),
      footerText: footerText,
      buttons: buttons,
    );
  }

  /// Extracts ordered placeholder indices from body (e.g. `{{1}}`, `{{2}}`).
  List<int> get bodyVariableIndices {
    final regex = RegExp(r'\{\{(\d+)\}\}');
    final indices = <int>{};
    for (final match in regex.allMatches(body)) {
      final idx = int.tryParse(match.group(1) ?? '');
      if (idx != null && idx > 0) indices.add(idx);
    }
    if (indices.isEmpty && variables.isNotEmpty) {
      return List<int>.generate(variables.length, (i) => i + 1);
    }
    final sorted = indices.toList()..sort();
    return sorted;
  }

  int get variableCount => bodyVariableIndices.length;

  bool get hasTextHeaderVariable =>
      (headerType?.toUpperCase() == 'TEXT') &&
      RegExp(r'\{\{\d+\}\}').hasMatch(headerText ?? '');

  bool get hasMediaHeader {
    final ht = headerType?.toUpperCase();
    return ht == 'IMAGE' || ht == 'VIDEO' || ht == 'DOCUMENT';
  }

  bool get isDocumentHeader => headerType?.toUpperCase() == 'DOCUMENT';

  bool get isApproved => status.toLowerCase() == 'approved';

  /// Buttons that accept dynamic suffix (`URL` with `{{1}}`) or `COPY_CODE`.
  List<({int index, String type, String text, bool isCopyCode})>
      get parameterizedButtons {
    final result = <({int index, String type, String text, bool isCopyCode})>[];
    for (var i = 0; i < buttons.length; i++) {
      final b = buttons[i];
      final type = (b['type'] ?? '').toString().toUpperCase();
      final text = (b['text'] ?? 'Button ${i + 1}').toString();
      final url = (b['url'] ?? '').toString();
      final hasUrlParam = type == 'URL' && RegExp(r'\{\{\d+\}\}').hasMatch(url);
      final isCopyCode = type == 'COPY_CODE';
      if (hasUrlParam || isCopyCode) {
        result.add((
          index: i,
          type: type,
          text: text,
          isCopyCode: isCopyCode,
        ));
      }
    }
    return result;
  }
}
