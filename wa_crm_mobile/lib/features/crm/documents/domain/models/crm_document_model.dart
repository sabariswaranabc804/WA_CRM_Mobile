import 'package:wa_crm_mobile/core/utils/json_utils.dart';

class CrmDocumentItem {
  final String id;
  final String name;
  final String? description;
  final String? category;
  final String? mimeType;
  final int sizeBytes;
  final String? relatedType;
  final String? relatedId;
  final String? relatedLabel;
  final List<String> tags;
  final String? uploadedByName;
  final String? createdAt;

  const CrmDocumentItem({
    required this.id,
    required this.name,
    this.description,
    this.category,
    this.mimeType,
    this.sizeBytes = 0,
    this.relatedType,
    this.relatedId,
    this.relatedLabel,
    this.tags = const [],
    this.uploadedByName,
    this.createdAt,
  });

  String get formattedSize {
    if (sizeBytes < 1024) return '$sizeBytes B';
    if (sizeBytes < 1024 * 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  factory CrmDocumentItem.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];
    final tags = rawTags is List
        ? rawTags.map((e) => e.toString()).where((s) => s.isNotEmpty).toList()
        : (rawTags is String && rawTags.trim().isNotEmpty
            ? rawTags
                .split(',')
                .map((e) => e.trim())
                .where((s) => s.isNotEmpty)
                .toList()
            : const <String>[]);

    return CrmDocumentItem(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ??
          json['title']?.toString() ??
          json['file_name']?.toString() ??
          'Document',
      description: json['description']?.toString(),
      category: json['category']?.toString() ?? json['document_type']?.toString(),
      mimeType: json['mime_type']?.toString(),
      sizeBytes: asInt(json['size_bytes'] ?? json['file_size'] ?? json['bytes']),
      relatedType: json['related_type']?.toString(),
      relatedId: json['related_id']?.toString(),
      relatedLabel: json['related_name']?.toString() ??
          json['deal_title']?.toString() ??
          json['lead_name']?.toString(),
      tags: tags,
      uploadedByName: json['uploaded_by_name']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

class CrmDocumentStats {
  final int total;
  final int totalSizeBytes;
  final int uploadedThisMonth;
  final Map<String, int> byCategory;

  const CrmDocumentStats({
    this.total = 0,
    this.totalSizeBytes = 0,
    this.uploadedThisMonth = 0,
    this.byCategory = const {},
  });

  int countFor(String category) => byCategory[category.toLowerCase()] ?? 0;

  String get formattedStorage {
    if (totalSizeBytes < 1024) return '$totalSizeBytes B stored';
    if (totalSizeBytes < 1024 * 1024) {
      return '${(totalSizeBytes / 1024).toStringAsFixed(1)} KB stored';
    }
    return '${(totalSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB stored';
  }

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
      totalSizeBytes: asInt(json['total_bytes'] ?? json['total_size_bytes']),
      uploadedThisMonth: asInt(json['uploaded_this_month']),
      byCategory: map,
    );
  }
}
