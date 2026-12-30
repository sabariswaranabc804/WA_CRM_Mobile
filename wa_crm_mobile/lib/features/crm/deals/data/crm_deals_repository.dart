import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_model.dart';
import 'package:wa_crm_mobile/features/crm/deals/domain/models/crm_deal_params.dart';

part 'crm_deals_repository.g.dart';

@riverpod
CrmDealsRepository crmDealsRepository(Ref ref) {
  return CrmDealsRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmDealsRepository {
  final ApiClient apiClient;

  CrmDealsRepository({required this.apiClient});

  Future<List<CrmPipeline>> getPipelines() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.pipelines,
    );
    final list = _extractList(response, keys: const ['pipelines', 'items']);
    return list.map(CrmPipeline.fromJson).toList();
  }

  Future<List<CrmBoardColumn>> getBoard(String pipelineId) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.dealsBoard,
      queryParameters: {'pipeline_id': pipelineId},
    );
    final data = _extractDataMap(response);
    final cols = data['columns'];
    if (cols is! List) return const [];
    return cols
        .whereType<Map>()
        .map((m) => CrmBoardColumn.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<CrmDealStats> getStats(String pipelineId) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.dealsStats,
      queryParameters: {'pipeline_id': pipelineId},
    );
    return CrmDealStats.fromJson(_extractDataMap(response));
  }

  Future<List<CrmDeal>> getDeals({
    required String pipelineId,
    String status = 'open',
    int limit = 200,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.deals,
      queryParameters: {
        'pipeline_id': pipelineId,
        'limit': limit,
        if (status != 'all') 'status': status,
      },
    );
    final list = _extractList(response, keys: const ['leads', 'deals', 'items']);
    return list.map(CrmDeal.fromJson).toList();
  }

  Future<CrmDeal> getDealById(String id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.deal(id),
    );
    return CrmDeal.fromJson(_extractDataMap(response));
  }

  Future<List<CrmDealActivity>> getDealActivities(String id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.dealActivities(id),
    );
    final list = _extractList(response, keys: const ['activities', 'items']);
    return list.map(CrmDealActivity.fromJson).toList();
  }

  Future<List<CrmDealTask>> getDealTasks(String id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.dealTasks(id),
    );
    final list = _extractList(response, keys: const ['tasks', 'items']);
    return list.map(CrmDealTask.fromJson).toList();
  }

  Future<CrmDeal> createDeal(CreateCrmDealParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.deals,
      params: params.toJson(),
    );
    return CrmDeal.fromJson(_extractDataMap(response));
  }

  Future<CrmDeal> updateDeal(String id, UpdateCrmDealParams params) async {
    final response = await apiClient.patchApiConnection(
      url: ApiEndpoints.deal(id),
      params: params.toJson(),
    );
    return CrmDeal.fromJson(_extractDataMap(response));
  }

  /// Dedicated stage transition endpoint (`POST /api/v1/leads/:id/stage`).
  /// Fixes `"At least one field to update"` caused by sending `stage_id` via PATCH.
  Future<CrmDeal> moveStage(String id, String stageId) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.dealStage(id),
      params: {'stage_id': int.tryParse(stageId) ?? stageId},
    );
    return CrmDeal.fromJson(_extractDataMap(response));
  }

  /// Dedicated owner assignment endpoint (`POST /api/v1/leads/:id/assign`).
  Future<void> assignOwner(String id, String? ownerId) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.dealAssign(id),
      params: {
        'owner_id': (ownerId == null || ownerId.isEmpty)
            ? null
            : (int.tryParse(ownerId) ?? ownerId),
      },
    );
  }

  /// Dedicated close endpoint (`POST /api/v1/leads/:id/close`) for Won / Lost.
  Future<void> closeDeal(
    String id, {
    required String status,
    String? lostReason,
  }) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.dealClose(id),
      params: {
        'status': status,
        if (lostReason != null && lostReason.trim().isNotEmpty)
          'lost_reason': lostReason.trim(),
      },
    );
  }

  Future<void> deleteDeal(String id) async {
    await apiClient.deleteApiConnection(url: ApiEndpoints.deal(id));
  }

  Future<void> createActivity(
    String dealId,
    CreateDealActivityParams params,
  ) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.dealActivities(dealId),
      params: params.toJson(),
    );
  }

  Future<void> createTask(String dealId, CreateDealTaskParams params) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.dealTasks(dealId),
      params: params.toJson(),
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
