// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactTag _$ContactTagFromJson(Map<String, dynamic> json) => _ContactTag(
  id: asInt(json['id']),
  name: json['name'] as String,
  color: json['color'] as String?,
);

Map<String, dynamic> _$ContactTagToJson(_ContactTag instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };

_Contact _$ContactFromJson(Map<String, dynamic> json) => _Contact(
  id: asInt(json['id']),
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  name: json['name'] as String?,
  phone: json['phone'] as String,
  email: json['email'] as String?,
  status: json['status'] as String? ?? 'active',
  optedOut: json['opted_out'] == null ? false : asBool(json['opted_out']),
  channelAccountId: asIntOrNull(json['channel_account_id']),
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => ContactTag.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  customFields: json['custom_fields'] as Map<String, dynamic>? ?? const {},
  fieldAccess: json['field_access'] == null
      ? null
      : FieldAccessInfo.fromJson(json['field_access'] as Map<String, dynamic>),
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$ContactToJson(_Contact instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'name': instance.name,
  'phone': instance.phone,
  'email': instance.email,
  'status': instance.status,
  'opted_out': instance.optedOut,
  'channel_account_id': instance.channelAccountId,
  'tags': instance.tags,
  'custom_fields': instance.customFields,
  'field_access': instance.fieldAccess,
  'created_at': instance.createdAt,
};

_ContactsPagedResponse _$ContactsPagedResponseFromJson(
  Map<String, dynamic> json,
) => _ContactsPagedResponse(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Contact.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  pagination: json['pagination'] == null
      ? null
      : ChatPagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ContactsPagedResponseToJson(
  _ContactsPagedResponse instance,
) => <String, dynamic>{
  'data': instance.data,
  'pagination': instance.pagination,
};
