import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/segments/domain/models/contact_list.dart';

part 'segments_repository.g.dart';

@riverpod
SegmentsRepository segmentsRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return SegmentsRepository(apiClient: client);
}

class SegmentsRepository {
  final ApiClient apiClient;

  SegmentsRepository({required this.apiClient});

  Future<List<ContactList>> listSegments() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contactLists,
    );

    final resMap = _toMap(response);
    final rawList = resMap['data'] is List
        ? resMap['data'] as List
        : (response is List ? response : []);

    final items = <ContactList>[];
    for (final item in rawList) {
      if (item is Map) {
        try {
          items.add(ContactList.fromJson(Map<String, dynamic>.from(item)));
        } catch (e, st) {
          developer.log('Failed to parse segment list: $e', error: e, stackTrace: st, name: 'SEGMENTS_REPO');
        }
      }
    }
    return items;
  }

  Future<ContactList> getSegment(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contactList(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return ContactList.fromJson(data);
  }

  Future<ContactList> createSegment({
    required String name,
    required String type,
    String? description,
    List<int>? contactIds,
    Map<String, dynamic>? filterRules,
  }) async {
    final payload = <String, dynamic>{
      'name': name,
      'type': type,
    };
    if (description != null) payload['description'] = description;
    if (contactIds != null) payload['contact_ids'] = contactIds;
    if (filterRules != null) payload['filter_rules'] = filterRules;

    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.contactLists,
      params: payload,
    );

    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return ContactList.fromJson(data);
  }

  Future<void> deleteSegment(int id) async {
    await apiClient.deleteApiConnection(
      url: ApiEndpoints.contactList(id),
    );
  }

  Future<SegmentPreview> previewSegment(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contactListPreview(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return SegmentPreview.fromJson(data);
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
