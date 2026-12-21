import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/activities/domain/models/crm_activity_model.dart';

final crmActivitiesRepositoryProvider = Provider<CrmActivitiesRepository>((ref) {
  return CrmActivitiesRepository(apiClient: ref.watch(apiClientProvider));
});

class CrmActivitiesRepository {
  final ApiClient apiClient;

  CrmActivitiesRepository({required this.apiClient});

  Future<List<CrmTaskItem>> getTasks({
    String view = 'all',
    int page = 1,
    int limit = 20,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmTasks,
      queryParameters: {'view': view, 'page': page, 'limit': limit},
    );
    return _extractList(response, keys: const ['items', 'tasks'])
        .map(CrmTaskItem.fromJson)
        .toList();
  }

  Future<CrmTasksSummary> getTasksSummary() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmTasksSummary,
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : raw;
    return CrmTasksSummary.fromJson(data);
  }

  Future<List<CrmMeetingItem>> getMeetings({required bool upcoming}) async {
    final now = DateTime.now().toUtc();
    final from = upcoming ? now : now.subtract(const Duration(days: 60));
    final to = upcoming ? now.add(const Duration(days: 60)) : now;
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.appointments,
      queryParameters: {
        'from': from.toIso8601String(),
        'to': to.toIso8601String(),
      },
    );
    return _extractList(response, keys: const ['appointments', 'items'])
        .map(CrmMeetingItem.fromJson)
        .toList();
  }

  Future<List<CrmCallItem>> getCalls({
    String kind = 'all',
    int page = 1,
    int limit = 20,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmCalls,
      queryParameters: {'kind': kind, 'page': page, 'limit': limit},
    );
    return _extractList(response, keys: const ['items', 'calls'])
        .map(CrmCallItem.fromJson)
        .toList();
  }

  List<Map<String, dynamic>> _extractList(
    dynamic response, {
    required List<String> keys,
  }) {
    if (response is List) {
      return response.whereType<Map>().map(Map<String, dynamic>.from).toList();
    }
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final dynamic data = raw['data'];
    if (data is List) {
      return data.whereType<Map>().map(Map<String, dynamic>.from).toList();
    }
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      for (final k in keys) {
        if (map[k] is List) {
          return (map[k] as List)
              .whereType<Map>()
              .map(Map<String, dynamic>.from)
              .toList();
        }
      }
    }
    for (final k in keys) {
      if (raw[k] is List) {
        return (raw[k] as List)
            .whereType<Map>()
            .map(Map<String, dynamic>.from)
            .toList();
      }
    }
    return const [];
  }
}
