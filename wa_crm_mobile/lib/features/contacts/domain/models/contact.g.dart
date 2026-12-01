// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ContactTag _$ContactTagFromJson(Map<String, dynamic> json) => _ContactTag(
  id: _stringFromJson(json['id']),
  name: json['name'] as String,
  color: json['color'] as String?,
);

Map<String, dynamic> _$ContactTagToJson(_ContactTag instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };

_ContactFieldAccess _$ContactFieldAccessFromJson(Map<String, dynamic> json) =>
    _ContactFieldAccess(
      reveal: json['reveal'] as String? ?? 'none',
      revealed: json['revealed'] as bool? ?? false,
      phone: json['phone'] as String? ?? 'full',
      email: json['email'] as String? ?? 'full',
    );

Map<String, dynamic> _$ContactFieldAccessToJson(_ContactFieldAccess instance) =>
    <String, dynamic>{
      'reveal': instance.reveal,
      'revealed': instance.revealed,
      'phone': instance.phone,
      'email': instance.email,
    };

_Contact _$ContactFromJson(Map<String, dynamic> json) => _Contact(
  id: _stringFromJson(json['id']),
  tenantId: json['tenant_id'] == null ? '' : _stringFromJson(json['tenant_id']),
  fullName: json['full_name'] as String?,
  firstName: json['first_name'] as String?,
  lastName: json['last_name'] as String?,
  name: json['name'] as String?,
  phone: json['phone'] as String? ?? '',
  email: json['email'] as String?,
  instagramHandle: json['instagram_handle'] as String?,
  optedOutWhatsapp: json['opted_out_whatsapp'] == null
      ? false
      : asBool(json['opted_out_whatsapp']),
  optedOutLegacy: json['opted_out'] == null ? false : asBool(json['opted_out']),
  isActive: json['is_active'] == null ? true : asBool(json['is_active']),
  tags: json['tags'] == null ? const [] : _tagsFromJson(json['tags']),
  attributes: json['attributes'] == null
      ? const {}
      : _mapFromJson(json['attributes']),
  fieldAccess: _fieldAccessFromJson(json['field_access']),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$ContactToJson(_Contact instance) => <String, dynamic>{
  'id': instance.id,
  'tenant_id': instance.tenantId,
  'full_name': instance.fullName,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'name': instance.name,
  'phone': instance.phone,
  'email': instance.email,
  'instagram_handle': instance.instagramHandle,
  'opted_out_whatsapp': instance.optedOutWhatsapp,
  'opted_out': instance.optedOutLegacy,
  'is_active': instance.isActive,
  'tags': instance.tags,
  'attributes': instance.attributes,
  'field_access': instance.fieldAccess,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

_ContactsPagedResponse _$ContactsPagedResponseFromJson(
  Map<String, dynamic> json,
) => _ContactsPagedResponse(
  contacts:
      (json['contacts'] as List<dynamic>?)
          ?.map((e) => Contact.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  total: (json['total'] as num?)?.toInt() ?? 0,
  limit: (json['limit'] as num?)?.toInt() ?? 15,
  offset: (json['offset'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ContactsPagedResponseToJson(
  _ContactsPagedResponse instance,
) => <String, dynamic>{
  'contacts': instance.contacts,
  'total': instance.total,
  'limit': instance.limit,
  'offset': instance.offset,
};
