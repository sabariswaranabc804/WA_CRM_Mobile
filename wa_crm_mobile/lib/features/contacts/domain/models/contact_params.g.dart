// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListContactsParams _$ListContactsParamsFromJson(Map<String, dynamic> json) =>
    _ListContactsParams(
      search: json['search'] as String?,
      status: json['status'] as String?,
      tagId: (json['tag_id'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      limit: (json['limit'] as num?)?.toInt() ?? 30,
    );

Map<String, dynamic> _$ListContactsParamsToJson(_ListContactsParams instance) =>
    <String, dynamic>{
      'search': instance.search,
      'status': instance.status,
      'tag_id': instance.tagId,
      'page': instance.page,
      'limit': instance.limit,
    };

_CreateContactParams _$CreateContactParamsFromJson(Map<String, dynamic> json) =>
    _CreateContactParams(
      phone: json['phone'] as String,
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      email: json['email'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      customFields: json['custom_fields'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$CreateContactParamsToJson(
  _CreateContactParams instance,
) => <String, dynamic>{
  'phone': instance.phone,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'email': instance.email,
  'tags': instance.tags,
  'custom_fields': instance.customFields,
};

_UpdateContactParams _$UpdateContactParamsFromJson(Map<String, dynamic> json) =>
    _UpdateContactParams(
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      tags: (json['tags'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      customFields: json['custom_fields'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$UpdateContactParamsToJson(
  _UpdateContactParams instance,
) => <String, dynamic>{
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'phone': instance.phone,
  'email': instance.email,
  'tags': instance.tags,
  'custom_fields': instance.customFields,
};
