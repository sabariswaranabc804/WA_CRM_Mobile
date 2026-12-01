// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_contact_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InboxTagOption _$InboxTagOptionFromJson(Map<String, dynamic> json) =>
    _InboxTagOption(
      id: json['id'] == null ? '' : _stringFromJson(json['id']),
      name: json['name'] as String? ?? '',
      color: json['color'] as String?,
    );

Map<String, dynamic> _$InboxTagOptionToJson(_InboxTagOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };

_ChatContactInfo _$ChatContactInfoFromJson(Map<String, dynamic> json) =>
    _ChatContactInfo(
      id: json['id'] == null ? '' : _stringFromJson(json['id']),
      fullName: json['full_name'] as String?,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      tags: json['tags'] == null ? const [] : _tagsFromJson(json['tags']),
    );

Map<String, dynamic> _$ChatContactInfoToJson(_ChatContactInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'tags': instance.tags,
    };
