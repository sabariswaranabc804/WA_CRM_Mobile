import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';

part 'contacts_repository.g.dart';

@riverpod
ContactsRepository contactsRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return ContactsRepository(apiClient: client);
}

class ContactsRepository {
  final ApiClient apiClient;

  ContactsRepository({required this.apiClient});

  Future<ContactsPagedResponse> listContacts(ListContactsParams params) async {
    final query = <String, dynamic>{
      'limit': params.limit,
      'offset': params.offset,
      if (params.search != null && params.search!.trim().isNotEmpty)
        'search': params.search!.trim(),
      if (params.tag != null && params.tag!.trim().isNotEmpty)
        'tag': params.tag!.trim(),
    };

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contacts,
      queryParameters: query,
    );

    final resMap = _toMap(response);
    final data = resMap['data'];

    // Live API format: { success: true, data: { contacts: [...], total: 41, limit: 15, offset: 0 } }
    if (data is Map) {
      final dataMap = _toMap(data);
      if (dataMap['contacts'] is List) {
        return ContactsPagedResponse.fromJson(dataMap);
      }
    }

    // Legacy / direct list fallback
    if (data is List) {
      final items = _parseContactsList(data);
      return ContactsPagedResponse(
        contacts: items,
        total: items.length,
        limit: params.limit,
        offset: params.offset,
      );
    }

    if (response is List) {
      final items = _parseContactsList(response);
      return ContactsPagedResponse(
        contacts: items,
        total: items.length,
        limit: params.limit,
        offset: params.offset,
      );
    }

    return const ContactsPagedResponse();
  }

  List<Contact> _parseContactsList(List<dynamic> rawList) {
    final items = <Contact>[];
    for (final item in rawList) {
      if (item is Map) {
        try {
          items.add(Contact.fromJson(_toMap(item)));
        } catch (e, st) {
          developer.log(
            'Failed to parse contact: $e',
            error: e,
            stackTrace: st,
            name: 'CONTACTS_REPO',
          );
        }
      }
    }
    return items;
  }

  Future<Contact> getContact(String id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contact(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? _toMap(resMap['data']) : resMap;
    return Contact.fromJson(data);
  }

  Future<Contact> createContact(CreateContactParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.contacts,
      params: params.toPayload(),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? _toMap(resMap['data']) : resMap;
    return Contact.fromJson(data);
  }

  Future<Contact> updateContact(String id, UpdateContactParams params) async {
    final response = await apiClient.patchApiConnection(
      url: ApiEndpoints.contact(id),
      params: params.toSafePayload(),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? _toMap(resMap['data']) : resMap;
    return Contact.fromJson(data);
  }

  Future<void> deleteContact(String id) async {
    await apiClient.deleteApiConnection(
      url: ApiEndpoints.contact(id),
    );
  }

  Future<List<ContactTag>> getTags() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.contactTags,
      );
      final resMap = _toMap(response);
      final list = resMap['data'] is List
          ? resMap['data'] as List
          : (response is List ? response : const []);

      return list
          .whereType<Map>()
          .map((m) => ContactTag.fromJson(_toMap(m)))
          .toList();
    } catch (_) {
      return const [];
    }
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
