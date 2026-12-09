// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CrmDocument _$CrmDocumentFromJson(Map<String, dynamic> json) => _CrmDocument(
  id: _readId(json, 'id') as String? ?? '',
  name: _readName(json, 'name') as String? ?? 'CRM Document',
  url: _readUrl(json, 'url') as String?,
  mimeType: json['mime_type'] as String?,
  sizeBytes: asIntOrNull(json['file_size']),
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$CrmDocumentToJson(_CrmDocument instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'mime_type': instance.mimeType,
      'file_size': instance.sizeBytes,
      'created_at': instance.createdAt,
    };
