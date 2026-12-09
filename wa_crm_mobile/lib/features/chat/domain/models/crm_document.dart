import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'crm_document.freezed.dart';
part 'crm_document.g.dart';

Object? _readId(Map<dynamic, dynamic> json, String key) =>
    (json['id'] ?? '').toString();

Object? _readName(Map<dynamic, dynamic> json, String key) =>
    (json['file_name'] ?? json['filename'] ?? json['name'] ?? 'CRM Document')
        .toString();

Object? _readUrl(Map<dynamic, dynamic> json, String key) =>
    (json['url'] ?? json['file_url'])?.toString();

/// CRM contact document metadata returned by `GET /crm/documents`.
@freezed
abstract class CrmDocument with _$CrmDocument {
  const factory CrmDocument({
    @JsonKey(readValue: _readId) @Default('') String id,
    @JsonKey(readValue: _readName) @Default('CRM Document') String name,
    @JsonKey(readValue: _readUrl) String? url,
    @JsonKey(name: 'mime_type') String? mimeType,
    @JsonKey(name: 'file_size', fromJson: asIntOrNull) int? sizeBytes,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _CrmDocument;

  factory CrmDocument.fromJson(Map<String, dynamic> json) =>
      _$CrmDocumentFromJson(json);
}
