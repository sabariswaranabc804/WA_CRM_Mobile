// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'template.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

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
      name: json['name'] as String,
      category: json['category'] as String? ?? 'UTILITY',
      language: json['language'] as String? ?? 'en',
      status: json['status'] as String? ?? 'APPROVED',
      components:
          (json['components'] as List<dynamic>?)
              ?.map(
                (e) => TemplateComponent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$MessageTemplateToJson(_MessageTemplate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'language': instance.language,
      'status': instance.status,
      'components': instance.components,
      'created_at': instance.createdAt,
    };
