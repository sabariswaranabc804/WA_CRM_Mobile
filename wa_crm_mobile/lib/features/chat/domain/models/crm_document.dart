import 'package:wa_crm_mobile/core/utils/json_utils.dart';

/// CRM contact document metadata returned by `GET /crm/documents`.
class CrmDocument {
  final String id;
  final String name;
  final String? url;
  final String? mimeType;
  final int? sizeBytes;
  final String? createdAt;

  const CrmDocument({
    required this.id,
    required this.name,
    this.url,
    this.mimeType,
    this.sizeBytes,
    this.createdAt,
  });

  factory CrmDocument.fromJson(Map<String, dynamic> map) {
    return CrmDocument(
      id: asString(map['id']),
      name: asString(
        map['file_name'] ?? map['filename'] ?? map['name'],
        'CRM Document',
      ),
      url: asStringOrNull(map['url'] ?? map['file_url']),
      mimeType: asStringOrNull(map['mime_type']),
      sizeBytes: asIntOrNull(map['file_size']),
      createdAt: asStringOrNull(map['created_at']),
    );
  }
}
