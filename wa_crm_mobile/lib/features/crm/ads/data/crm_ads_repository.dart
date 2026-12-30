import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_model.dart';
import 'package:wa_crm_mobile/features/crm/ads/domain/models/crm_ads_params.dart';

part 'crm_ads_repository.g.dart';

@riverpod
CrmAdsRepository crmAdsRepository(Ref ref) {
  return CrmAdsRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmAdsRepository {
  final ApiClient apiClient;

  CrmAdsRepository({required this.apiClient});

  Future<CrmAdsAnalytics> getAnalytics({int days = 30}) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.adsAnalytics,
      queryParameters: {'days': days},
    );
    return CrmAdsAnalytics.fromJson(_unwrapMap(response));
  }

  Future<List<CrmAdCampaign>> getCampaigns() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.adsCampaigns,
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final dynamic data = raw['data'];
    List<dynamic> list = const [];
    if (data is List) {
      list = data;
    } else if (data is Map && data['campaigns'] is List) {
      list = data['campaigns'] as List;
    }
    return list
        .whereType<Map>()
        .map((m) => CrmAdCampaign.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<({List<CrmAdConversation> items, int total})> getConversations({
    int days = 30,
    int page = 1,
    int limit = 25,
    String? leadStatus,
    String? campaignId,
    String? search,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.adsConversations,
      queryParameters: {
        'days': days,
        'page': page,
        'limit': limit,
        if (leadStatus != null && leadStatus != 'all')
          'lead_status': leadStatus,
        if (campaignId != null && campaignId != 'all')
          'campaign_id': campaignId,
        if (search != null && search.trim().isNotEmpty) 'q': search.trim(),
      },
    );
    final data = _unwrapMap(response);
    final rawList = data['attributions'] is List
        ? data['attributions'] as List
        : const [];
    final items = rawList
        .whereType<Map>()
        .map((m) => CrmAdConversation.fromJson(Map<String, dynamic>.from(m)))
        .toList();
    return (items: items, total: asInt(data['total'] ?? items.length));
  }

  Future<CrmAdCampaign> createCampaign(CreateAdCampaignParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.adsCampaigns,
      params: params.toJson(),
    );
    return CrmAdCampaign.fromJson(_unwrapMap(response));
  }

  Future<void> deleteCampaign(String id) async {
    await apiClient.deleteApiConnection(url: '${ApiEndpoints.adsCampaigns}/$id');
  }

  Future<void> recordSpend({
    required String campaignId,
    required String spendDate,
    required double spend,
    int? impressions,
  }) async {
    await apiClient.postApiConnection(
      url: '${ApiEndpoints.adsCampaigns}/$campaignId/spend',
      params: {
        'spend_date': spendDate,
        'spend': spend,
        'impressions': impressions,
      },
    );
  }

  Map<String, dynamic> _unwrapMap(dynamic response) {
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    if (raw['data'] is Map) {
      return Map<String, dynamic>.from(raw['data'] as Map);
    }
    return raw;
  }
}
