import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_model.dart';
import 'package:wa_crm_mobile/features/crm/leads/domain/models/crm_lead_params.dart';

part 'crm_leads_repository.g.dart';

@riverpod
CrmLeadsRepository crmLeadsRepository(Ref ref) {
  return CrmLeadsRepository(apiClient: ref.watch(apiClientProvider));
}

class CrmLeadsRepository {
  final ApiClient apiClient;

  CrmLeadsRepository({required this.apiClient});

  Future<CrmLeadsPage> getLeads({
    int page = 1,
    int limit = 20,
    String sort = 'created_at',
    String? status,
    String? source,
    String? ownerId,
    String? search,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmLeads,
      queryParameters: {
        'page': page,
        'limit': limit,
        'sort': sort,
        if (status != null && status.isNotEmpty && status != 'all')
          'status': status,
        if (source != null && source.isNotEmpty) 'source': source,
        if (ownerId != null && ownerId.isNotEmpty) 'owner_id': ownerId,
        if (search != null && search.trim().isNotEmpty) 'q': search.trim(),
      },
    );
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final dynamic dataNode = raw['data'];
    List<dynamic> list = const [];
    int total = 0;

    if (dataNode is List) {
      list = dataNode;
      total = asInt(raw['total'] ?? raw['pagination']?['total'] ?? list.length);
    } else if (dataNode is Map) {
      final map = Map<String, dynamic>.from(dataNode);
      if (map['items'] is List) {
        list = map['items'] as List;
      } else if (map['leads'] is List) {
        list = map['leads'] as List;
      }
      total = asInt(map['total'] ?? raw['total'] ?? list.length);
    }

    final items = list
        .whereType<Map>()
        .map((m) => CrmLead.fromJson(Map<String, dynamic>.from(m)))
        .toList();

    return CrmLeadsPage(
      items: items,
      total: total,
      hasMore: items.length >= limit,
    );
  }

  Future<CrmLeadsStats> getStats() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmLeadsStats,
    );
    return CrmLeadsStats.fromJson(_unwrapDataMap(response));
  }

  Future<CrmLead> getLeadById(String id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmLead(id),
    );
    return CrmLead.fromJson(_unwrapDataMap(response));
  }

  /// Fetches active team users for the Owner filter & assignment dropdown (`GET /api/v1/users`).
  Future<List<CrmLeadOwnerOption>> getOwners() async {
    final response = await apiClient.getApiConnection(url: ApiEndpoints.users);
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    final dynamic dataNode = raw['data'];
    List<dynamic> list = const [];
    if (dataNode is List) {
      list = dataNode;
    } else if (dataNode is Map) {
      final usersNode = dataNode['users'] ?? dataNode['items'];
      if (usersNode is List) list = usersNode;
    }
    return list
        .whereType<Map>()
        .map((m) {
          final map = Map<String, dynamic>.from(m);
          final id = map['id']?.toString() ?? '';
          final name = map['name']?.toString().trim() ?? '';
          return CrmLeadOwnerOption(
            id: id,
            name: name.isNotEmpty ? name : 'User #$id',
          );
        })
        .where((o) => o.id.isNotEmpty)
        .toList();
  }

  Future<CrmLeadMutationResult> createLead(CreateCrmLeadParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.crmLeads,
      params: params.toJson(),
    );
    final data = _unwrapDataMap(response);
    final leadMap = data['lead'] is Map
        ? Map<String, dynamic>.from(data['lead'] as Map)
        : data;
    final duplicates = data['duplicates'] is List
        ? (data['duplicates'] as List).length
        : 0;
    return CrmLeadMutationResult(
      lead: CrmLead.fromJson(leadMap),
      duplicateCount: duplicates,
    );
  }

  Future<CrmLead> updateLead(String id, UpdateCrmLeadParams params) async {
    final response = await apiClient.patchApiConnection(
      url: ApiEndpoints.crmLead(id),
      params: params.toJson(),
    );
    final data = _unwrapDataMap(response);
    final leadMap = data['lead'] is Map
        ? Map<String, dynamic>.from(data['lead'] as Map)
        : data;
    return CrmLead.fromJson(leadMap);
  }

  Future<void> deleteLead(String id) async {
    await apiClient.deleteApiConnection(url: ApiEndpoints.crmLead(id));
  }

  Future<String?> convertLead(String id, ConvertCrmLeadParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.crmLeadConvert(id),
      params: params.toJson(),
    );
    final data = _unwrapDataMap(response);
    final deal = data['deal'];
    if (deal is Map && deal['id'] != null) {
      return deal['id'].toString();
    }
    return data['deal_id']?.toString();
  }

  Map<String, dynamic> _unwrapDataMap(dynamic response) {
    final raw = response is Map
        ? Map<String, dynamic>.from(response)
        : <String, dynamic>{};
    if (raw['data'] is Map) {
      return Map<String, dynamic>.from(raw['data'] as Map);
    }
    return raw;
  }
}
