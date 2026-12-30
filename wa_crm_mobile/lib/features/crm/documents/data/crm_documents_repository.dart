import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';

part 'crm_documents_repository.g.dart';

@riverpod
CrmDocumentsRepository crmDocumentsRepository(Ref ref) {
  return CrmDocumentsRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmDocumentsRepository {
  final ApiClient apiClient;

  CrmDocumentsRepository({required this.apiClient});

  Future<List<CrmDocumentItem>> getDocuments({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
    String? relatedType,
    String? relatedId,
    String? uploadedBy,
    String? tag,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmDocuments,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (category != null && category.isNotEmpty && category != 'all')
          'category': category,
        if (search != null && search.trim().isNotEmpty) 'q': search.trim(),
        if (relatedType != null &&
            relatedType.isNotEmpty &&
            relatedType != 'all')
          'related_type': relatedType,
        if (relatedId != null && relatedId.isNotEmpty) 'related_id': relatedId,
        if (uploadedBy != null && uploadedBy.isNotEmpty && uploadedBy != 'all')
          'uploaded_by': uploadedBy,
        if (tag != null && tag.isNotEmpty && tag != 'all') 'tag': tag,
      },
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final dynamic data = raw['data'];
    List<dynamic> list = const [];
    if (data is List) {
      list = data;
    } else if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      if (map['items'] is List) {
        list = map['items'] as List;
      } else if (map['documents'] is List) {
        list = map['documents'] as List;
      }
    }
    return list
        .whereType<Map>()
        .map((m) => CrmDocumentItem.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<CrmDocumentStats> getStats() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmDocumentsStats,
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : raw;
    return CrmDocumentStats.fromJson(data);
  }

  Future<List<String>> getTags() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmDocumentsTags,
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'];
    if (data is List) {
      return data.map((e) => e.toString()).where((s) => s.isNotEmpty).toList();
    }
    return const [];
  }

  Future<void> uploadDocument({
    required String filePath,
    required String fileName,
    String? name,
    String category = 'document',
    String? description,
    String? tags,
    String? relatedType,
    String? relatedId,
    bool shareLinked = false,
  }) async {
    final map = <String, dynamic>{
      'file': await MultipartFile.fromFile(filePath, filename: fileName),
      'name': (name == null || name.trim().isEmpty) ? fileName : name.trim(),
      'category': category,
      if (description != null && description.trim().isNotEmpty)
        'description': description.trim(),
      if (tags != null && tags.trim().isNotEmpty) 'tags': tags.trim(),
      if (relatedType != null && relatedType.isNotEmpty)
        'related_type': relatedType,
      if (relatedId != null && relatedId.isNotEmpty) 'related_id': relatedId,
      if (shareLinked) 'share_linked': 'true',
    };
    await apiClient.postMultipartApiConnection(
      url: ApiEndpoints.crmDocuments,
      formData: FormData.fromMap(map),
    );
  }

  Future<List<int>> fetchDocumentBytes(
    String id, {
    bool inline = false,
  }) {
    return apiClient.getBytesApiConnection(
      url: '${ApiEndpoints.crmDocument(id)}/file',
      queryParameters: inline ? {'inline': '1'} : null,
    );
  }

  Future<void> updateDocument({
    required String id,
    required String name,
    required String category,
    String? tags,
    String? description,
  }) async {
    await apiClient.patchApiConnection(
      url: ApiEndpoints.crmDocument(id),
      params: {
        'name': name.trim(),
        'category': category,
        'tags': (tags == null || tags.trim().isEmpty) ? '' : tags.trim(),
        'description': (description == null || description.trim().isEmpty)
            ? null
            : description.trim(),
      },
    );
  }

  Future<void> deleteDocument(String id) async {
    await apiClient.deleteApiConnection(url: ApiEndpoints.crmDocument(id));
  }
}
