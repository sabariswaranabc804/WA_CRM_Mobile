// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListContactsParams _$ListContactsParamsFromJson(Map<String, dynamic> json) =>
    _ListContactsParams(
      search: json['search'] as String?,
      tag: json['tag'] as String?,
      limit: (json['limit'] as num?)?.toInt() ?? 15,
      offset: (json['offset'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ListContactsParamsToJson(_ListContactsParams instance) =>
    <String, dynamic>{
      'search': instance.search,
      'tag': instance.tag,
      'limit': instance.limit,
      'offset': instance.offset,
    };

_CreateContactParams _$CreateContactParamsFromJson(Map<String, dynamic> json) =>
    _CreateContactParams(
      fullName: json['full_name'] as String,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      instagramHandle: json['instagram_handle'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
    );

Map<String, dynamic> _$CreateContactParamsToJson(
  _CreateContactParams instance,
) => <String, dynamic>{
  'full_name': instance.fullName,
  'phone': instance.phone,
  'email': instance.email,
  'instagram_handle': instance.instagramHandle,
  'tags': instance.tags,
};

_UpdateContactParams _$UpdateContactParamsFromJson(Map<String, dynamic> json) =>
    _UpdateContactParams(
      fullName: json['full_name'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      instagramHandle: json['instagram_handle'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$UpdateContactParamsToJson(
  _UpdateContactParams instance,
) => <String, dynamic>{
  'full_name': instance.fullName,
  'phone': instance.phone,
  'email': instance.email,
  'instagram_handle': instance.instagramHandle,
  'tags': instance.tags,
};
