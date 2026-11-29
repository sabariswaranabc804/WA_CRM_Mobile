import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

part 'templates_repository.g.dart';

@riverpod
TemplatesRepository templatesRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return TemplatesRepository(apiClient: client);
}

class TemplatesRepository {
  final ApiClient apiClient;

  TemplatesRepository({required this.apiClient});

  Future<List<MessageTemplate>> listTemplates({
    String? category,
    String? status,
    String? search,
  }) async {
    final query = <String, dynamic>{};
    if (category != null && category != 'all') query['category'] = category;
    if (status != null && status != 'all') query['status'] = status;
    if (search != null && search.trim().isNotEmpty) query['search'] = search.trim();

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.templates,
      queryParameters: query,
    );

    final resMap = _toMap(response);
    final rawList = resMap['data'] is List
        ? resMap['data'] as List
        : (response is List ? response : []);

    final items = <MessageTemplate>[];
    for (final item in rawList) {
      if (item is Map) {
        try {
          items.add(MessageTemplate.fromJson(Map<String, dynamic>.from(item)));
        } catch (e, st) {
          developer.log('Failed to parse template: $e', error: e, stackTrace: st, name: 'TEMPLATES_REPO');
        }
      }
    }
    return items;
  }

  Future<void> syncTemplates() async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.syncTemplates,
      params: const {},
    );
  }

  Future<MessageTemplate> getTemplate(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.template(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return MessageTemplate.fromJson(data);
  }

  Map<String, dynamic> _toMap(dynamic response) {
    if (response is Map<String, dynamic>) return response;
    if (response is Map) return Map<String, dynamic>.from(response);
    if (response is String && response.trim().startsWith('{')) {
      try {
        return jsonDecode(response) as Map<String, dynamic>;
      } catch (_) {}
    }
    return <String, dynamic>{};
  }
}
