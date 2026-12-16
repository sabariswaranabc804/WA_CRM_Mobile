import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_params.dart';
import 'package:wa_crm_mobile/features/campaigns/domain/models/campaign_template.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

part 'campaigns_repository.g.dart';

@riverpod
CampaignsRepository campaignsRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return CampaignsRepository(apiClient: client);
}

class CampaignsRepository {
  final ApiClient apiClient;

  CampaignsRepository({required this.apiClient});

  Future<List<Campaign>> listCampaigns(ListCampaignsParams params) async {
    final normalizedStatus =
        (params.status == null || params.status!.isEmpty || params.status == 'all')
            ? null
            : params.status;
    final query = <String, dynamic>{
      'limit': params.limit,
      'offset': params.offset,
      'channel': ?params.channel,
      'status': ?normalizedStatus,
    };

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaigns,
      queryParameters: query,
    );

    final rawList = _extractList(response, keys: ['campaigns', 'items']);
    return _parseList(rawList, Campaign.fromJson, 'campaign');
  }

  Future<Campaign> getCampaign(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaign(id),
    );
    return Campaign.fromJson(_extractMap(response));
  }

  Future<CampaignStats> getStats(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaignStats(id),
    );
    return CampaignStats.fromJson(_extractMap(response));
  }

  Future<List<CampaignRecipient>> getRecipients(
    int id, {
    int limit = 50,
    int offset = 0,
    String? status,
  }) async {
    final normalizedStatus =
        (status == null || status.isEmpty || status == 'all') ? null : status;
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.campaignRecipients(id),
      queryParameters: <String, dynamic>{
        'limit': limit,
        'offset': offset,
        'status': ?normalizedStatus,
      },
    );
    final rawList = _extractList(response, keys: ['recipients', 'items']);
    return _parseList(rawList, CampaignRecipient.fromJson, 'recipient');
  }

  Future<Campaign> createCampaign(CreateCampaignParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.campaigns,
      params: params.toPayload(),
    );
    return Campaign.fromJson(_extractMap(response));
  }

  Future<void> deleteCampaign(int id) async {
    await apiClient.deleteApiConnection(url: ApiEndpoints.campaign(id));
  }

  Future<void> launchCampaign(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.campaignLaunch(id),
      params: <String, dynamic>{},
    );
  }

  Future<void> pauseCampaign(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.campaignPause(id),
      params: <String, dynamic>{},
    );
  }

  Future<void> cancelCampaign(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.campaignCancel(id),
      params: <String, dynamic>{},
    );
  }

  Future<List<ChannelAccount>> getChannelAccounts({String? channel}) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.channelAccounts,
      queryParameters: channel != null ? {'channel': channel} : null,
    );
    final rawList = _extractList(response, keys: ['accounts', 'items']);
    final parsed = _parseList(rawList, ChannelAccount.fromJson, 'channel_account');
    if (channel == null || channel.isEmpty) return parsed;
    return parsed
        .where((a) => a.channel.toLowerCase() == channel.toLowerCase())
        .toList();
  }

  Future<CampaignTemplateOption?> getTemplateById(int id) async {
    try {
      final response = await apiClient.getApiConnection(
        url: '${ApiEndpoints.templates}/$id',
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        final inner = data['data'] is Map<String, dynamic>
            ? data['data'] as Map<String, dynamic>
            : (data['template'] is Map<String, dynamic>
                ? data['template'] as Map<String, dynamic>
                : data);
        return CampaignTemplateOption.fromJson(inner);
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  Future<List<CampaignTemplateOption>> getApprovedTemplates({
    String channel = 'whatsapp',
    String status = 'approved',
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.templates,
      queryParameters: {
        'channel': channel,
        'status': status,
      },
    );
    final rawList = _extractList(response, keys: ['templates', 'items']);
    return _parseList(
      rawList,
      CampaignTemplateOption.fromJson,
      'template',
    );
  }

  Map<String, dynamic> _extractMap(dynamic response) {
    final resMap = _toMap(response);
    if (resMap['data'] is Map) {
      return _toMap(resMap['data']);
    }
    return resMap;
  }

  List<dynamic> _extractList(dynamic response, {List<String> keys = const []}) {
    if (response is List) return response;
    final resMap = _toMap(response);
    final data = resMap['data'];
    if (data is List) return data;
    if (data is Map) {
      final nested = _toMap(data);
      for (final key in keys) {
        if (nested[key] is List) return nested[key] as List<dynamic>;
      }
    }
    for (final key in keys) {
      if (resMap[key] is List) return resMap[key] as List<dynamic>;
    }
    return const [];
  }

  List<T> _parseList<T>(
    List<dynamic> rawList,
    T Function(Map<String, dynamic>) fromJson,
    String label,
  ) {
    final items = <T>[];
    for (final item in rawList) {
      if (item is Map) {
        try {
          items.add(fromJson(_toMap(item)));
        } catch (e, st) {
          developer.log(
            'Failed to parse $label: $e',
            error: e,
            stackTrace: st,
            name: 'CAMPAIGNS_REPO',
          );
        }
      }
    }
    return items;
  }

  Map<String, dynamic> _toMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return <String, dynamic>{};
  }
}
