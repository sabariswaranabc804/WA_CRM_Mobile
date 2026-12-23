import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/setup/domain/models/crm_setup_model.dart';

part 'crm_setup_repository.g.dart';

@riverpod
CrmSetupRepository crmSetupRepository(Ref ref) {
  return CrmSetupRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmSetupRepository {
  final ApiClient apiClient;

  CrmSetupRepository({required this.apiClient});

  Future<CrmSettingsData> getSettings() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmSettings,
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'] is Map
        ? Map<String, dynamic>.from(raw['data'] as Map)
        : raw;
    return CrmSettingsData.fromJson(data);
  }

  Future<void> saveSettings(Map<String, dynamic> payload) async {
    await apiClient.putApiConnection(
      url: ApiEndpoints.crmSettings,
      params: payload,
    );
  }

  Future<List<CrmAssignmentRule>> getRules() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.pipelineRules,
    );
    return _extractList(response).map(CrmAssignmentRule.fromJson).toList();
  }

  Future<void> createRule(Map<String, dynamic> payload) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.pipelineRules,
      params: payload,
    );
  }

  Future<void> updateRule(String id, Map<String, dynamic> payload) async {
    await apiClient.patchApiConnection(
      url: '${ApiEndpoints.pipelineRules}/$id',
      params: payload,
    );
  }

  Future<void> toggleRule(String id, bool isActive) async {
    await updateRule(id, {'is_active': isActive});
  }

  Future<void> deleteRule(String id) async {
    await apiClient.deleteApiConnection(
      url: '${ApiEndpoints.pipelineRules}/$id',
    );
  }

  Future<List<CrmTeamItem>> getTeams() async {
    final response = await apiClient.getApiConnection(url: ApiEndpoints.teams);
    return _extractList(response).map(CrmTeamItem.fromJson).toList();
  }

  Future<void> createTeam({
    required String name,
    int? managerUserId,
    required List<String> memberIds,
  }) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.teams,
      params: {
        'name': name.trim(),
        'manager_user_id': managerUserId,
        'member_ids': memberIds,
      },
    );
  }

  Future<void> updateTeam(
    String id, {
    required String name,
    int? managerUserId,
    required List<String> memberIds,
  }) async {
    await apiClient.patchApiConnection(
      url: '${ApiEndpoints.teams}/$id',
      params: {
        'name': name.trim(),
        'manager_user_id': managerUserId,
        'member_ids': memberIds,
      },
    );
  }

  Future<void> deleteTeam(String id) async {
    await apiClient.deleteApiConnection(url: '${ApiEndpoints.teams}/$id');
  }

  List<Map<String, dynamic>> _extractList(dynamic response) {
    if (response is List) {
      return response.whereType<Map>().map(Map<String, dynamic>.from).toList();
    }
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final data = raw['data'];
    if (data is List) {
      return data.whereType<Map>().map(Map<String, dynamic>.from).toList();
    }
    return const [];
  }
}
