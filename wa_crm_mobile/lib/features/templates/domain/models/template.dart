import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'template.freezed.dart';
part 'template.g.dart';

@freezed
abstract class TemplateComponent with _$TemplateComponent {
  const factory TemplateComponent({
    required String type, // 'HEADER', 'BODY', 'FOOTER', 'BUTTONS'
    String? format, // 'TEXT', 'IMAGE', 'DOCUMENT'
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
    required String name,
    @Default('UTILITY') String category, // 'MARKETING', 'UTILITY', 'AUTHENTICATION'
    @Default('en') String language,
    @Default('APPROVED') String status, // 'APPROVED', 'PENDING', 'REJECTED'
    @Default([]) List<TemplateComponent> components,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _MessageTemplate;

  factory MessageTemplate.fromJson(Map<String, dynamic> json) =>
      _$MessageTemplateFromJson(json);

  String get bodyText {
    for (final c in components) {
      if (c.type.toUpperCase() == 'BODY') {
        return c.text ?? '';
      }
    }
    return '';
  }

  String get headerText {
    for (final c in components) {
      if (c.type.toUpperCase() == 'HEADER' && c.text != null) {
        return c.text!;
      }
    }
    return '';
  }

  String get footerText {
    for (final c in components) {
      if (c.type.toUpperCase() == 'FOOTER' && c.text != null) {
        return c.text!;
      }
    }
    return '';
  }

  bool get isApproved => status.toUpperCase() == 'APPROVED';
}
