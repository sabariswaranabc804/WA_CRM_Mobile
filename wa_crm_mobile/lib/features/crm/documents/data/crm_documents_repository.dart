import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/documents/domain/models/crm_document_model.dart';

final crmDocumentsRepositoryProvider = Provider<CrmDocumentsRepository>((ref) {
  return CrmDocumentsRepository(apiClient: ref.watch(apiClientProvider));
});

class CrmDocumentsRepository {
  final ApiClient apiClient;

  CrmDocumentsRepository({required this.apiClient});

  Future<List<CrmDocumentItem>> getDocuments({
    int page = 1,
    int limit = 20,
    String? category,
    String? search,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmDocuments,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (category != null && category.isNotEmpty && category != 'all')
          'category': category,
        if (search != null && search.trim().isNotEmpty) 'q': search.trim(),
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
}
