import 'dart:convert';
import 'dart:developer' as developer;
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_contact_info.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/crm_document.dart';

part 'chat_repository.g.dart';

@riverpod
ChatRepository chatRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return ChatRepository(apiClient: client);
}

class ChatRepository {
  final ApiClient apiClient;

  ChatRepository({required this.apiClient});

  Future<ChatConversation> listConversations({
    required Map<String, dynamic> params,
  }) async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.conversations,
        queryParameters: params,
      );
      return ChatConversation.fromJson(_toMap(response));
    } catch (e) {
      developer.log("Error in listConversations: $e");
      rethrow;
    }
  }

  Future<ChatConversationDataItem> getConversation(String conversationId) async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.conversation(conversationId),
      );
      final map = _toMap(response);
      final payload = map['data'] is Map ? _toMap(map['data']) : map;
      return ChatConversationDataItem.fromJson(payload);
    } catch (e) {
      developer.log("Error in getConversation: $e");
      rethrow;
    }
  }

  Future<ChatThreadResponse> getThread({
    required String conversationId,
    int page = 1,
    int limit = 50,
  }) async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.conversationThread(conversationId),
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );
      return ChatThreadResponse.fromJson(_toMap(response));
    } catch (e) {
      developer.log("Error in getThread: $e");
      rethrow;
    }
  }

  Future<ChatThreadEntry?> sendTextReply({
    required String conversationId,
    required String body,
  }) async {
    try {
      final response = await apiClient.postApiConnection(
        url: ApiEndpoints.conversationReply(conversationId),
        params: {'body': body},
      );
      return _parseEntryFromResponse(response);
    } catch (e) {
      developer.log("Error in sendTextReply: $e");
      rethrow;
    }
  }

  Future<ChatThreadEntry?> sendTemplateReply({
    required String conversationId,
    required String templateId,
    List<String>? templateBodyValues,
    Map<String, dynamic>? templateParams,
  }) async {
    try {
      final payload = <String, dynamic>{
        'template_id': templateId,
        if (templateBodyValues != null && templateBodyValues.isNotEmpty)
          'template_body_values': templateBodyValues,
        if (templateParams != null && templateParams.isNotEmpty)
          'template_params': templateParams,
      };
      final response = await apiClient.postApiConnection(
        url: ApiEndpoints.conversationReply(conversationId),
        params: payload,
      );
      return _parseEntryFromResponse(response);
    } catch (e) {
      developer.log("Error in sendTemplateReply: $e");
      rethrow;
    }
  }

  Future<ChatThreadEntry?> sendMediaReply({
    required String conversationId,
    required String filePath,
    required String contentType,
    String? caption,
  }) async {
    try {
      final fileName = filePath.split(RegExp(r'[/\\]')).last;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(filePath, filename: fileName),
        'content_type': contentType,
        if (caption != null && caption.trim().isNotEmpty)
          'body': caption.trim(),
      });

      final response = await apiClient.postMultipartApiConnection(
        url: ApiEndpoints.conversationReply(conversationId),
        formData: formData,
      );
      return _parseEntryFromResponse(response);
    } catch (e) {
      developer.log("Error in sendMediaReply: $e");
      rethrow;
    }
  }

  Future<ChatThreadEntry?> addNote({
    required String conversationId,
    required String body,
  }) async {
    try {
      final response = await apiClient.postApiConnection(
        url: ApiEndpoints.conversationNotes(conversationId),
        params: {'body': body},
      );
      return _parseEntryFromResponse(response, defaultEntryType: 'note');
    } catch (e) {
      developer.log("Error in addNote: $e");
      rethrow;
    }
  }

  Future<void> deleteNote({
    required String conversationId,
    required String noteId,
  }) async {
    try {
      await apiClient.deleteApiConnection(
        url: ApiEndpoints.conversationNote(conversationId, noteId),
      );
    } catch (e) {
      developer.log("Error in deleteNote: $e");
      rethrow;
    }
  }

  Future<ChatContactInfo> getConversationContact(String conversationId) async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.conversationContact(conversationId),
      );
      final map = _toMap(response);
      final payload = map['data'] is Map ? _toMap(map['data']) : map;
      return ChatContactInfo.fromJson(payload);
    } catch (e) {
      developer.log("Error in getConversationContact: $e");
      rethrow;
    }
  }

  Future<ChatContactInfo> updateConversationContact({
    required String conversationId,
    String? fullName,
    List<String>? tags,
  }) async {
    try {
      final body = <String, dynamic>{
        'full_name': ?fullName,
        'tags': ?tags,
      };
      final response = await apiClient.patchApiConnection(
        url: ApiEndpoints.conversationContact(conversationId),
        params: body,
      );
      final map = _toMap(response);
      final payload = map['data'] is Map ? _toMap(map['data']) : map;
      return ChatContactInfo.fromJson(payload);
    } catch (e) {
      developer.log("Error in updateConversationContact: $e");
      rethrow;
    }
  }

  Future<List<InboxTagOption>> listInboxTags() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.inboxTags,
      );
      List<dynamic> rawList = const [];
      if (response is List) {
        rawList = response;
      } else {
        final map = _toMap(response);
        final inner = map['data'] ?? map['tags'];
        if (inner is List) rawList = inner;
      }

      return rawList.map((item) {
        if (item is String) {
          return InboxTagOption(id: item, name: item);
        }
        return InboxTagOption.fromJson(_toMap(item));
      }).where((t) => t.name.isNotEmpty).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> closeConversation(String conversationId) async {
    try {
      await apiClient.postApiConnection(
        url: ApiEndpoints.conversationClose(conversationId),
        params: const <String, dynamic>{},
      );
    } catch (e) {
      developer.log("Error in closeConversation: $e");
      rethrow;
    }
  }

  Future<void> markRead(String conversationId) async {
    try {
      await apiClient.postApiConnection(
        url: ApiEndpoints.conversationRead(conversationId),
        params: const <String, dynamic>{},
      );
    } catch (_) {
      // Non-critical if marking read fails silently.
    }
  }

  Future<Map<String, dynamic>> getMediaInfo(String messageId) async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.messageMediaInfo(messageId),
      );
      final map = _toMap(response);
      return map['data'] is Map ? _toMap(map['data']) : map;
    } catch (_) {
      return <String, dynamic>{};
    }
  }

  Future<Map<String, dynamic>> startConversation(
    StartConversationParams params,
  ) async {
    try {
      final payload = Map<String, dynamic>.from(params.toJson())
        ..removeWhere((_, v) => v == null);
      final response = await apiClient.postApiConnection(
        url: ApiEndpoints.startConversation,
        params: payload,
      );
      return _toMap(response);
    } catch (e) {
      developer.log("Error in startConversation: $e");
      rethrow;
    }
  }

  /// Finds an existing WhatsApp conversation for [contactId], or `null` if none exists.
  Future<ChatConversationDataItem?> findExistingWhatsappConversation({
    required String contactId,
  }) async {
    final existing = await listConversations(
      params: {'channel': 'whatsapp', 'contact_id': contactId},
    );
    final match = existing.data.where((c) => c.contactId == contactId).toList();
    if (match.isNotEmpty) {
      return match.first;
    }
    return null;
  }

  /// Resolves the default active WhatsApp channel account id from `GET /channel-accounts`.
  Future<int?> getDefaultWhatsappChannelAccountId() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.channelAccounts,
        queryParameters: const {'channel': 'whatsapp'},
      );
      List<dynamic> rawList = const [];
      if (response is List) {
        rawList = response;
      } else {
        final map = _toMap(response);
        final inner = map['data'];
        if (inner is List) {
          rawList = inner;
        } else if (inner is Map) {
          final nested = inner['accounts'] ?? inner['items'];
          if (nested is List) rawList = nested;
        } else {
          final top = map['accounts'] ?? map['items'];
          if (top is List) rawList = top;
        }
      }

      final accounts = rawList
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .where((m) {
        final ch = (m['channel'] ?? 'whatsapp').toString().toLowerCase();
        return ch == 'whatsapp';
      }).toList();

      if (accounts.isEmpty) return null;
      final connected = accounts.where((m) {
        final st = (m['status'] ?? '').toString().toLowerCase();
        return st == 'connected' || st == 'active';
      }).toList();
      final chosen = connected.isNotEmpty ? connected.first : accounts.first;
      return int.tryParse(chosen['id']?.toString() ?? '');
    } catch (e) {
      developer.log("Error in getDefaultWhatsappChannelAccountId: $e");
      return null;
    }
  }

  /// Starts a brand-new WhatsApp conversation with an initial approved template.
  Future<ChatConversationDataItem?> startWhatsappConversationWithTemplate({
    required String contactId,
    required String phone,
    required String templateId,
    int? channelAccountId,
    List<String>? templateBodyValues,
    Map<String, dynamic>? templateParams,
  }) async {
    final resolvedChannelId =
        channelAccountId ?? await getDefaultWhatsappChannelAccountId();
    final parsedContactId = int.tryParse(contactId);
    final parsedTemplateId = int.tryParse(templateId);

    final payload = <String, dynamic>{
      'contact_id': ?parsedContactId,
      if (phone.trim().isNotEmpty) 'phone': phone.trim(),
      'channel_account_id': ?resolvedChannelId,
      'template_id': parsedTemplateId ?? templateId,
      if (templateBodyValues != null && templateBodyValues.isNotEmpty)
        'template_body_values': templateBodyValues,
      if (templateParams != null && templateParams.isNotEmpty)
        'template_params': templateParams,
    };

    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.startConversation,
      params: payload,
    );
    final started = _toMap(response);
    final convId = _extractConversationId(started);
    if (convId != null && convId.isNotEmpty) {
      return getConversation(convId);
    }
    return null;
  }

  String? _extractConversationId(Map<String, dynamic> started) {
    final data = started['data'];
    if (data is Map) {
      final id = data['conversation_id']?.toString() ?? data['id']?.toString();
      if (id != null && id.isNotEmpty) return id;
    }
    return started['conversation_id']?.toString() ?? started['id']?.toString();
  }

  /// Resolves an existing WhatsApp conversation for [contactId] or creates a new one.
  Future<ChatConversationDataItem?> findOrStartWhatsappConversation({
    required String contactId,
    required String phone,
  }) async {
    final existing = await findExistingWhatsappConversation(
      contactId: contactId,
    );
    if (existing != null) {
      return existing;
    }

    final channelAccountId = await getDefaultWhatsappChannelAccountId();
    final started = await startConversation(
      StartConversationParams(
        contactId: int.tryParse(contactId),
        phone: phone,
        channelAccountId: channelAccountId,
      ),
    );
    final convId = _extractConversationId(started);
    if (convId != null && convId.isNotEmpty) {
      return getConversation(convId);
    }
    return null;
  }

  /// Lists CRM documents associated with [contactId] (`GET /crm/documents`).
  Future<List<CrmDocument>> listCrmDocuments({
    required String contactId,
    int limit = 50,
  }) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.crmDocuments,
      queryParameters: {'contact_id': contactId, 'limit': limit},
    );

    List<dynamic> raw = const [];
    if (response is Map && response['data'] is List) {
      raw = response['data'] as List;
    } else if (response is Map &&
        response['data'] is Map &&
        response['data']['documents'] is List) {
      raw = response['data']['documents'] as List;
    } else if (response is List) {
      raw = response;
    }

    return raw
        .whereType<Map>()
        .map((m) => CrmDocument.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }

  Future<int?> tryGetUnreadCount() async {
    try {
      return await getUnreadCount();
    } catch (_) {
      return null;
    }
  }

  Future<int> getUnreadCount() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.unreadCount,
    );
    final resMap = _toMap(response);
    final nested = resMap['data'] is Map ? _toMap(resMap['data']) : const {};
    final raw = resMap['count'] ??
        resMap['unread_count'] ??
        resMap['total_unread'] ??
        nested['count'] ??
        nested['unread_count'] ??
        nested['total_unread'];
    return asIntOrNull(raw) ?? 0;
  }

  ChatThreadEntry? _parseEntryFromResponse(
    dynamic response, {
    String defaultEntryType = 'message',
  }) {
    final map = _toMap(response);
    dynamic rawEntry = map['data'] ?? map['message'] ?? map['note'];
    if (rawEntry == null && map['id'] != null) {
      rawEntry = map;
    }
    if (rawEntry is Map) {
      final entryMap = _toMap(rawEntry);
      if (entryMap['id'] != null) {
        entryMap.putIfAbsent('entry_type', () => defaultEntryType);
        return ChatThreadEntry.fromJson(entryMap);
      }
    }
    return null;
  }

  Future<List<Map<String, dynamic>>> listUsers() async {
    final response = await apiClient.getApiConnection(url: ApiEndpoints.users);
    final map = _toMap(response);
    final data = map['data'];
    if (data is Map && data['users'] is List) {
      return (data['users'] as List)
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    return const [];
  }

  Future<List<Map<String, dynamic>>> listTeams() async {
    final response = await apiClient.getApiConnection(url: ApiEndpoints.teams);
    final map = _toMap(response);
    final data = map['data'];
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    }
    return const [];
  }

  Future<String> assignConversation(
    String conversationId, {
    String? assignedTo,
    String? owningTeamId,
    String? expectedAssigneeId,
    bool isUnassign = false,
  }) async {
    final body = <String, dynamic>{
      'expected_assignee_id': expectedAssigneeId,
      if (isUnassign) 'assigned_to': null,
      if (!isUnassign && assignedTo != null) 'assigned_to': assignedTo,
      if (!isUnassign && owningTeamId != null) 'owning_team_id': owningTeamId,
    };
    final response = await apiClient.postApiConnection(
      url: '${ApiEndpoints.conversations}/$conversationId/assign',
      params: body,
    );
    final map = _toMap(response);
    return map['message']?.toString() ?? 'Conversation assignment updated';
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
