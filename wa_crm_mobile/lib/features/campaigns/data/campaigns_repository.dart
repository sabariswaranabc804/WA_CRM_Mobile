import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';

part 'campaigns_repository.g.dart';

@riverpod
CampaignsRepository campaignsRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return CampaignsRepository(apiClient: client);
}

class CampaignsRepository {
  final ApiClient apiClient;

  CampaignsRepository({required this.apiClient});

  Future<CampaignsPagedResponse> listCampaigns(ListCampaignsParams params) async {
    final query = <String, dynamic>{
      'page': params.page,
      'limit': params.limit,
    };
    if (params.status != null && params.status!.isNotEmpty) {
      query['status'] = params.status;
    }

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaigns,
      queryParameters: query,
    );

    final resMap = _toMap(response);

    if (resMap.containsKey('data') && resMap['data'] is List) {
      final rawList = resMap['data'] as List;
      final items = <Campaign>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(Campaign.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log('Failed to parse campaign: $e', error: e, stackTrace: st, name: 'CAMPAIGNS_REPO');
          }
        }
      }

      final paginationMap = resMap['pagination'];
      final pagination = paginationMap is Map
          ? ChatPagination.fromJson(Map<String, dynamic>.from(paginationMap))
          : ChatPagination(page: params.page, totalPages: 1, total: items.length);

      return CampaignsPagedResponse(data: items, pagination: pagination);
    }

    if (response is List) {
      final items = <Campaign>[];
      for (final item in response) {
        if (item is Map) {
          try {
            items.add(Campaign.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log('Failed to parse campaign: $e', error: e, stackTrace: st, name: 'CAMPAIGNS_REPO');
          }
        }
      }
      return CampaignsPagedResponse(
        data: items,
        pagination: ChatPagination(page: params.page, totalPages: 1, total: items.length),
      );
    }

    return const CampaignsPagedResponse();
  }

  Future<Campaign> getCampaign(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaign(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return Campaign.fromJson(data);
  }

  Future<CampaignStats> getStats(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaignStats(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return CampaignStats.fromJson(data);
  }

  Future<List<CampaignRecipient>> getRecipients(int id, {int page = 1, int limit = 50}) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaignRecipients(id),
      queryParameters: {'page': page, 'limit': limit},
    );
    final resMap = _toMap(response);
    final rawList = resMap['data'] is List ? resMap['data'] as List : (response is List ? response : []);

    final items = <CampaignRecipient>[];
    for (final item in rawList) {
      if (item is Map) {
        try {
          items.add(CampaignRecipient.fromJson(Map<String, dynamic>.from(item)));
        } catch (_) {}
      }
    }
    return items;
  }

  Future<Campaign> createCampaign(CreateCampaignParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.campaigns,
      params: params.toJson(),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return Campaign.fromJson(data);
  }

  Future<void> launchCampaign(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.campaignLaunch(id),
      params: const {},
    );
  }

  Future<void> pauseCampaign(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.campaignPause(id),
      params: const {},
    );
  }

  Future<void> cancelCampaign(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.campaignCancel(id),
      params: const {},
    );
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
