import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/pipelines/domain/models/crm_pipeline_preset.dart';

part 'crm_pipelines_repository.g.dart';

@riverpod
CrmPipelinesRepository crmPipelinesRepository(Ref ref) {
  return CrmPipelinesRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmPipelinesRepository {
  final ApiClient apiClient;

  CrmPipelinesRepository({required this.apiClient});

  Future<List<CrmPipeline>> getPipelines() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.pipelines,
    );
    return _extractList(response).map(CrmPipeline.fromJson).toList();
  }

  Future<List<CrmPipelinePreset>> getPresets() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.pipelinePresets,
    );
    return _extractList(response).map(CrmPipelinePreset.fromJson).toList();
  }

  Future<CrmPipeline> createFromPreset({
    required String industryKey,
    required String name,
    required bool isDefault,
  }) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.pipelineFromPreset,
      params: {
        'industry_key': industryKey,
        'name': name.trim(),
        'is_default': isDefault,
      },
    );
    return CrmPipeline.fromJson(_extractDataMap(response));
  }

  Future<void> makeDefault(String pipelineId) async {
    await apiClient.patchApiConnection(
      url: ApiEndpoints.pipeline(pipelineId),
      params: const {'is_default': true},
    );
  }

  Future<void> deletePipeline(String pipelineId) async {
    await apiClient.deleteApiConnection(url: ApiEndpoints.pipeline(pipelineId));
  }

  Future<void> saveStages(
    String pipelineId,
    List<CrmEditableStage> stages,
  ) async {
    await apiClient.putApiConnection(
      url: ApiEndpoints.pipelineStages(pipelineId),
      params: {
        'stages': [
          for (var i = 0; i < stages.length; i++) stages[i].toPayload(i),
        ],
      },
    );
  }

  Map<String, dynamic> _extractDataMap(dynamic response) {
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    if (raw['data'] is Map) {
      return Map<String, dynamic>.from(raw['data'] as Map);
    }
    return raw;
  }

  List<Map<String, dynamic>> _extractList(dynamic response) {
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
    if (data is Map && data['items'] is List) {
      return (data['items'] as List)
          .whereType<Map>()
          .map(Map<String, dynamic>.from)
          .toList();
    }
    return const [];
  }
}
