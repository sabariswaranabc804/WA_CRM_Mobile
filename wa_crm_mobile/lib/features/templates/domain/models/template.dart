import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'template.freezed.dart';
part 'template.g.dart';

@freezed
abstract class TemplateVariable with _$TemplateVariable {
  const factory TemplateVariable({
    @Default('') String name,
    @Default('text') String type,
    String? sample,
  }) = _TemplateVariable;

  factory TemplateVariable.fromJson(Map<String, dynamic> json) =>
      _$TemplateVariableFromJson(json);
}

@freezed
abstract class TemplateButton with _$TemplateButton {
  const TemplateButton._();

  const factory TemplateButton({
    @Default('QUICK_REPLY') String type,
    @Default('') String text,
    String? url,
    @JsonKey(name: 'url_example') String? urlExample,
    @JsonKey(name: 'phone_number') String? phoneNumber,
    String? example,
    @JsonKey(name: 'flow_id', fromJson: asStringOrNull) String? flowId,
    @JsonKey(name: 'flow_action') String? flowAction,
    @JsonKey(name: 'navigate_screen') String? navigateScreen,
    @JsonKey(name: 'flow_external_id', fromJson: asStringOrNull)
    String? flowExternalId,
  }) = _TemplateButton;

  factory TemplateButton.fromJson(Map<String, dynamic> json) =>
      _$TemplateButtonFromJson(json);

  String get upperType => type.toUpperCase();

  bool get hasUrlParameter =>
      upperType == 'URL' && RegExp(r'\{\{\d+\}\}').hasMatch(url ?? '');

  Map<String, dynamic> toPayload() {
    switch (upperType) {
      case 'URL':
        return {
          'type': 'URL',
          'text': text.trim(),
          'url': (url ?? '').trim(),
          if (hasUrlParameter && (urlExample ?? '').trim().isNotEmpty)
            'url_example': urlExample!.trim(),
        };
      case 'PHONE_NUMBER':
        return {
          'type': 'PHONE_NUMBER',
          'text': text.trim(),
          'phone_number': (phoneNumber ?? '').trim(),
        };
      case 'COPY_CODE':
        return {
          'type': 'COPY_CODE',
          'text': text.trim().isEmpty ? 'Copy code' : text.trim(),
          if ((example ?? '').trim().isNotEmpty) 'example': example!.trim(),
        };
      case 'FLOW':
        final trimmedFlowId = (flowId ?? '').trim();
        final dynamic resolvedFlowId = int.tryParse(trimmedFlowId) ??
            (trimmedFlowId.isNotEmpty ? trimmedFlowId : null);
        return {
          'type': 'FLOW',
          'text': text.trim(),
          'flow_id': ?resolvedFlowId,
          'flow_action': (flowAction ?? 'navigate').trim(),
          if ((navigateScreen ?? '').trim().isNotEmpty)
            'navigate_screen': navigateScreen!.trim(),
        };
      default:
        return {
          'type': 'QUICK_REPLY',
          'text': text.trim(),
        };
    }
  }
}

@freezed
abstract class TemplateComponent with _$TemplateComponent {
  const factory TemplateComponent({
    required String type, // 'HEADER', 'BODY', 'FOOTER', 'BUTTONS'
    String? format, // 'TEXT', 'IMAGE', 'VIDEO', 'DOCUMENT'
    String? text,
    dynamic buttons,
  }) = _TemplateComponent;

  factory TemplateComponent.fromJson(Map<String, dynamic> json) =>
      _$TemplateComponentFromJson(json);
}

@freezed
abstract class MessageTemplate with _$MessageTemplate {
  const MessageTemplate._();

  const factory MessageTemplate({
    @JsonKey(fromJson: asInt) required int id,
    @JsonKey(name: 'tenant_id', fromJson: asIntOrNull) int? tenantId,
    required String name,
    @Default('whatsapp') String channel,
    @Default('') String category,
    @Default('en') String language,
    @Default('draft') String status,
    @Default('') String body,
    String? subject,
    @Default([]) List<TemplateVariable> variables,
    @JsonKey(name: 'header_type') String? headerType,
    @JsonKey(name: 'header_text') String? rawHeaderText,
    @JsonKey(name: 'header_sample') String? headerSample,
    @JsonKey(name: 'header_media_url') String? headerMediaUrl,
    @JsonKey(name: 'footer_text') String? rawFooterText,
    @Default([]) List<TemplateButton> buttons,
    @JsonKey(name: 'rejection_reason') String? rejectionReason,
    @JsonKey(name: 'external_template_id', fromJson: asStringOrNull)
    String? externalTemplateId,
    @Default([]) List<TemplateComponent> components,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _MessageTemplate;

  factory MessageTemplate.fromJson(Map<String, dynamic> json) =>
      _$MessageTemplateFromJson(json);

  String get bodyText {
    if (body.isNotEmpty) return body;
    for (final c in components) {
      if (c.type.toUpperCase() == 'BODY' && c.text != null) {
        return c.text!;
      }
    }
    return '';
  }

  String get headerText {
    if ((rawHeaderText ?? '').isNotEmpty) return rawHeaderText!;
    for (final c in components) {
      if (c.type.toUpperCase() == 'HEADER' && c.text != null) {
        return c.text!;
      }
    }
    return '';
  }

  String? get effectiveHeaderType {
    if ((headerType ?? '').isNotEmpty) return headerType!.toUpperCase();
    for (final c in components) {
      if (c.type.toUpperCase() == 'HEADER') {
        if ((c.format ?? '').isNotEmpty) return c.format!.toUpperCase();
        if ((c.text ?? '').isNotEmpty) return 'TEXT';
      }
    }
    return null;
  }

  String get footerText {
    if ((rawFooterText ?? '').isNotEmpty) return rawFooterText!;
    for (final c in components) {
      if (c.type.toUpperCase() == 'FOOTER' && c.text != null) {
        return c.text!;
      }
    }
    return '';
  }

  List<TemplateButton> get effectiveButtons {
    if (buttons.isNotEmpty) return buttons;
    for (final c in components) {
      if (c.type.toUpperCase() == 'BUTTONS' && c.buttons is List) {
        return (c.buttons as List)
            .whereType<Map>()
            .map((b) => TemplateButton.fromJson(Map<String, dynamic>.from(b)))
            .toList();
      }
    }
    return const [];
  }

  List<int> get bodyVariableIndices {
    final indices = <int>{};
    for (final m in RegExp(r'\{\{(\d+)\}\}').allMatches(bodyText)) {
      final n = int.tryParse(m.group(1) ?? '');
      if (n != null && n > 0) indices.add(n);
    }
    final sorted = indices.toList()..sort();
    return sorted;
  }

  bool get headerHasVariable =>
      effectiveHeaderType == 'TEXT' &&
      RegExp(r'\{\{1\}\}').hasMatch(headerText);

  List<({String slot, String name, String? sample})> get parameterEntries {
    final list = <({String slot, String name, String? sample})>[];

    if (headerHasVariable) {
      list.add((
        slot: 'Header {{1}}',
        name: 'header_text',
        sample: headerSample,
      ));
    }

    for (final idx in bodyVariableIndices) {
      final vIdx = idx - 1;
      final meta = (vIdx >= 0 && vIdx < variables.length) ? variables[vIdx] : null;
      list.add((
        slot: 'Body {{$idx}}',
        name: (meta?.name.isNotEmpty ?? false) ? meta!.name : 'var_$idx',
        sample: meta?.sample,
      ));
    }

    for (final btn in effectiveButtons) {
      if (btn.hasUrlParameter) {
        list.add((
          slot: 'Button "${btn.text}" URL',
          name: 'url_suffix',
          sample: btn.urlExample,
        ));
      } else if (btn.upperType == 'COPY_CODE' &&
          category.toUpperCase() != 'AUTHENTICATION') {
        list.add((
          slot: 'Button "${btn.text}" code',
          name: 'coupon_code',
          sample: btn.example,
        ));
      }
    }

    return list;
  }

  int get parameterCount => parameterEntries.length;

  String get renderedBodyPreview {
    var out = bodyText;
    for (final idx in bodyVariableIndices) {
      final vIdx = idx - 1;
      final meta = (vIdx >= 0 && vIdx < variables.length) ? variables[vIdx] : null;
      final sample = meta?.sample;
      final name = (meta?.name.isNotEmpty ?? false) ? meta!.name : 'var_$idx';
      final replacement =
          (sample != null && sample.trim().isNotEmpty) ? sample.trim() : '[$name]';
      out = out.replaceAll('{{$idx}}', replacement);
    }
    return out;
  }

  String get normalizedStatus => status.toLowerCase();
  String get normalizedChannel => channel.toLowerCase();
  bool get isWhatsApp => normalizedChannel == 'whatsapp';
  bool get isEmail => normalizedChannel == 'email';
  bool get isApproved => normalizedStatus == 'approved';
  bool get isDraft => normalizedStatus == 'draft';
  bool get isPending => normalizedStatus == 'pending';
  bool get isRejected => normalizedStatus == 'rejected';
  bool get isPaused => normalizedStatus == 'paused';
  bool get isDisabled => normalizedStatus == 'disabled';

  bool get canEdit => isDraft || isRejected;
  bool get canSubmit => isWhatsApp && (isDraft || isRejected);
  bool get canCheckStatus => isWhatsApp && isPending;

  String get headerMediaFilename {
    final url = headerMediaUrl ?? '';
    if (url.isEmpty) return 'Document';
    final noQuery = url.split('?').first;
    final lastSeg = noQuery.split('/').last;
    if (lastSeg.isEmpty) return 'Document';
    try {
      return Uri.decodeComponent(lastSeg);
    } catch (_) {
      return lastSeg;
    }
  }
}
