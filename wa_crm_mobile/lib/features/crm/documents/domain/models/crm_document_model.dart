import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmDocumentItem {
  final String id;
  final String name;
  final String? category;
  final String? mimeType;
  final int sizeBytes;
  final String? relatedType;
  final String? uploadedByName;
  final String? createdAt;

  const CrmDocumentItem({
    required this.id,
    required this.name,
    this.category,
    this.mimeType,
    this.sizeBytes = 0,
    this.relatedType,
    this.uploadedByName,
    this.createdAt,
  });

  factory CrmDocumentItem.fromJson(Map<String, dynamic> json) {
    return CrmDocumentItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ??
          json['title']?.toString() ??
          json['file_name']?.toString() ??
          'Document',
      category: json['category']?.toString() ?? json['document_type']?.toString(),
      mimeType: json['mime_type']?.toString(),
      sizeBytes: asInt(json['size_bytes'] ?? json['file_size']),
      relatedType: json['related_type']?.toString(),
      uploadedByName: json['uploaded_by_name']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

class CrmDocumentStats {
  final int total;
  final int totalSizeBytes;
  final Map<String, int> byCategory;

  const CrmDocumentStats({
    this.total = 0,
    this.totalSizeBytes = 0,
    this.byCategory = const {},
  });

  int countFor(String category) => byCategory[category] ?? 0;

  factory CrmDocumentStats.fromJson(Map<String, dynamic> json) {
    final map = <String, int>{};
    final rawCat = json['by_category'];
    if (rawCat is Map) {
      rawCat.forEach((k, v) {
        map[k.toString().toLowerCase()] = asInt(v);
      });
    }
    return CrmDocumentStats(
      total: asInt(json['total']),
      totalSizeBytes: asInt(json['total_size_bytes'] ?? json['storage_bytes']),
      byCategory: map,
    );
  }
}
