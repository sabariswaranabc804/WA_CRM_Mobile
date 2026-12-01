// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TemplateVariable _$TemplateVariableFromJson(Map<String, dynamic> json) =>
    _TemplateVariable(
      name: json['name'] as String? ?? '',
      type: json['type'] as String? ?? 'text',
      sample: json['sample'] as String?,
    );

Map<String, dynamic> _$TemplateVariableToJson(_TemplateVariable instance) =>
    <String, dynamic>{
      'name': instance.name,
      'type': instance.type,
      'sample': instance.sample,
    };

_TemplateButton _$TemplateButtonFromJson(Map<String, dynamic> json) =>
    _TemplateButton(
      type: json['type'] as String? ?? 'QUICK_REPLY',
      text: json['text'] as String? ?? '',
      url: json['url'] as String?,
      urlExample: json['url_example'] as String?,
      phoneNumber: json['phone_number'] as String?,
      example: json['example'] as String?,
      flowId: asStringOrNull(json['flow_id']),
      flowAction: json['flow_action'] as String?,
      navigateScreen: json['navigate_screen'] as String?,
      flowExternalId: asStringOrNull(json['flow_external_id']),
    );

Map<String, dynamic> _$TemplateButtonToJson(_TemplateButton instance) =>
    <String, dynamic>{
      'type': instance.type,
      'text': instance.text,
      'url': instance.url,
      'url_example': instance.urlExample,
      'phone_number': instance.phoneNumber,
      'example': instance.example,
      'flow_id': instance.flowId,
      'flow_action': instance.flowAction,
      'navigate_screen': instance.navigateScreen,
      'flow_external_id': instance.flowExternalId,
    };

_TemplateComponent _$TemplateComponentFromJson(Map<String, dynamic> json) =>
    _TemplateComponent(
      type: json['type'] as String,
      format: json['format'] as String?,
      text: json['text'] as String?,
      buttons: json['buttons'],
    );

Map<String, dynamic> _$TemplateComponentToJson(_TemplateComponent instance) =>
    <String, dynamic>{
      'type': instance.type,
      'format': instance.format,
      'text': instance.text,
      'buttons': instance.buttons,
    };

_MessageTemplate _$MessageTemplateFromJson(Map<String, dynamic> json) =>
    _MessageTemplate(
      id: asInt(json['id']),
      tenantId: asIntOrNull(json['tenant_id']),
      name: json['name'] as String,
      channel: json['channel'] as String? ?? 'whatsapp',
      category: json['category'] as String? ?? '',
      language: json['language'] as String? ?? 'en',
      status: json['status'] as String? ?? 'draft',
      body: json['body'] as String? ?? '',
      subject: json['subject'] as String?,
      variables:
          (json['variables'] as List<dynamic>?)
              ?.map((e) => TemplateVariable.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      headerType: json['header_type'] as String?,
      rawHeaderText: json['header_text'] as String?,
      headerSample: json['header_sample'] as String?,
      headerMediaUrl: json['header_media_url'] as String?,
      rawFooterText: json['footer_text'] as String?,
      buttons:
          (json['buttons'] as List<dynamic>?)
              ?.map((e) => TemplateButton.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      rejectionReason: json['rejection_reason'] as String?,
      externalTemplateId: asStringOrNull(json['external_template_id']),
      components:
          (json['components'] as List<dynamic>?)
              ?.map(
                (e) => TemplateComponent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$MessageTemplateToJson(_MessageTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': instance.tenantId,
      'name': instance.name,
      'channel': instance.channel,
      'category': instance.category,
      'language': instance.language,
      'status': instance.status,
      'body': instance.body,
      'subject': instance.subject,
      'variables': instance.variables,
      'header_type': instance.headerType,
      'header_text': instance.rawHeaderText,
      'header_sample': instance.headerSample,
      'header_media_url': instance.headerMediaUrl,
      'footer_text': instance.rawFooterText,
      'buttons': instance.buttons,
      'rejection_reason': instance.rejectionReason,
      'external_template_id': instance.externalTemplateId,
      'components': instance.components,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
