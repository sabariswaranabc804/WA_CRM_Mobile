import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';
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
      'page': params.page,
      'limit': params.limit,
    };
    if (params.search != null && params.search!.trim().isNotEmpty) {
      query['search'] = params.search!.trim();
    }
    if (params.status != null && params.status!.isNotEmpty) {
      query['status'] = params.status;
    }
    if (params.tagId != null) {
      query['tag_id'] = params.tagId;
    }

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contacts,
      queryParameters: query,
    );

    final resMap = _toMap(response);

    if (resMap.containsKey('data') && resMap['data'] is List) {
      final rawList = resMap['data'] as List;
      final items = <Contact>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(Contact.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log('Failed to parse contact: $e', error: e, stackTrace: st, name: 'CONTACTS_REPO');
          }
        }
      }

      final paginationMap = resMap['pagination'];
      final pagination = paginationMap is Map
          ? ChatPagination.fromJson(Map<String, dynamic>.from(paginationMap))
          : ChatPagination(page: params.page, totalPages: 1, total: items.length);

      return ContactsPagedResponse(data: items, pagination: pagination);
    }

    if (response is List) {
      final items = <Contact>[];
      for (final item in response) {
        if (item is Map) {
          try {
            items.add(Contact.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log('Failed to parse contact: $e', error: e, stackTrace: st, name: 'CONTACTS_REPO');
          }
        }
      }
      return ContactsPagedResponse(
        data: items,
        pagination: ChatPagination(page: params.page, totalPages: 1, total: items.length),
      );
    }

    return const ContactsPagedResponse();
  }

  Future<Contact> getContact(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.contact(id),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return Contact.fromJson(data);
  }

  Future<Contact> createContact(CreateContactParams params) async {
    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.contacts,
      params: params.toJson(),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return Contact.fromJson(data);
  }

  Future<Contact> updateContact(int id, UpdateContactParams params) async {
    final response = await apiClient.patchApiConnection(
      url: ApiEndpoints.contact(id),
      params: params.toSafePayload(),
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return Contact.fromJson(data);
  }

  Future<void> deleteContact(int id) async {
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
          : (response is List ? response : []);

      return list
          .whereType<Map>()
          .map((m) => ContactTag.fromJson(Map<String, dynamic>.from(m)))
          .toList();
    } catch (_) {
      return [];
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
