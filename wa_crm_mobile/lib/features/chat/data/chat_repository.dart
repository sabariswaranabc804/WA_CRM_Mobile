import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';

part 'chat_repository.g.dart';

@riverpod
ChatRepository chatRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return ChatRepository(apiClient: client);
}

class ChatRepository {
  final ApiClient apiClient;

  ChatRepository({required this.apiClient});

  Future<ConversationsPagedResponse> listConversations(
    ListConversationsParams params,
  ) async {
    final query = <String, dynamic>{
      'channel': params.channel,
      'page': params.page,
      'limit': params.limit,
    };

    if (params.status != 'all') {
      query['status'] = params.status;
    }

    if (params.assignedTo != null && params.assignedTo!.isNotEmpty) {
      query['assigned_to'] = params.assignedTo;
    }

    if (params.owningTeamId != null) {
      query['owning_team_id'] = params.owningTeamId;
    }

    if (params.search != null && params.search!.trim().isNotEmpty) {
      query['search'] = params.search!.trim();
    }

    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.conversations,
      queryParameters: query,
    );

    final Map<String, dynamic> resMap = _toMap(response);

    if (resMap.containsKey('data') && resMap['data'] is List) {
      final rawList = resMap['data'] as List;
      final items = <ChatConversation>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(ChatConversation.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log(
              'Failed to parse conversation item: $e',
              error: e,
              stackTrace: st,
              name: 'CHAT_REPO',
            );
          }
        }
      }

      final paginationMap = resMap['pagination'];
      final pagination = paginationMap is Map
          ? ChatPagination.fromJson(Map<String, dynamic>.from(paginationMap))
          : ChatPagination(
              page: params.page,
              totalPages: 1,
              total: items.length,
            );

      return ConversationsPagedResponse(
        data: items,
        pagination: pagination,
      );
    }

    if (response is List) {
      final items = <ChatConversation>[];
      for (final item in response) {
        if (item is Map) {
          try {
            items.add(ChatConversation.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log(
              'Failed to parse conversation item: $e',
              error: e,
              stackTrace: st,
              name: 'CHAT_REPO',
            );
          }
        }
      }
      return ConversationsPagedResponse(
        data: items,
        pagination: ChatPagination(page: params.page, totalPages: 1, total: items.length),
      );
    }

    return const ConversationsPagedResponse();
  }

  Future<ChatConversation> getConversation(int id) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.conversation(id),
    );

    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;

    return ChatConversation.fromJson(data);
  }

  /// Fetches unified thread containing messages and internal notes ordered chronologically.
  Future<MessagesPagedResponse> getThread(int conversationId, {int page = 1, int limit = 50}) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.conversationThread(conversationId),
      queryParameters: {
        'page': page,
        'limit': limit,
      },
    );

    return _parseMessagesResponse(response, page);
  }

  Future<MessagesPagedResponse> listMessages(ListMessagesParams params) async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.conversationMessages(params.conversationId),
      queryParameters: {
        'page': params.page,
        'limit': params.limit,
      },
    );

    return _parseMessagesResponse(response, params.page);
  }

  MessagesPagedResponse _parseMessagesResponse(dynamic response, int page) {
    final resMap = _toMap(response);

    if (resMap.containsKey('data') && resMap['data'] is List) {
      final rawList = resMap['data'] as List;
      final items = <ChatMessage>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(ChatMessage.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log(
              'Failed to parse message/thread item: $e',
              error: e,
              stackTrace: st,
              name: 'CHAT_REPO',
            );
          }
        }
      }

      final paginationMap = resMap['pagination'];
      final pagination = paginationMap is Map
          ? ChatPagination.fromJson(Map<String, dynamic>.from(paginationMap))
          : ChatPagination(
              page: page,
              totalPages: 1,
              total: items.length,
            );

      return MessagesPagedResponse(
        data: items,
        pagination: pagination,
      );
    }

    if (response is List) {
      final items = <ChatMessage>[];
      for (final item in response) {
        if (item is Map) {
          try {
            items.add(ChatMessage.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log(
              'Failed to parse message item: $e',
              error: e,
              stackTrace: st,
              name: 'CHAT_REPO',
            );
          }
        }
      }
      return MessagesPagedResponse(
        data: items,
        pagination: ChatPagination(page: page, totalPages: 1, total: items.length),
      );
    }

    return const MessagesPagedResponse();
  }

  Future<void> sendReply(SendReplyParams params) async {
    final body = <String, dynamic>{};
    if (params.body != null && params.body!.isNotEmpty) {
      body['body'] = params.body;
    }
    if (params.templateId != null) {
      body['template_id'] = params.templateId;
    }

    await apiClient.postApiConnection(
      url: ApiEndpoints.conversationReply(params.conversationId),
      params: body,
    );
  }

  /// Starts a new conversation via POST /conversations/start
  Future<ChatConversation> startConversation(StartConversationParams params) async {
    final payload = <String, dynamic>{};
    if (params.contactId != null) payload['contact_id'] = params.contactId;
    if (params.phone != null && params.phone!.isNotEmpty) payload['phone'] = params.phone;
    if (params.channelAccountId != null) payload['channel_account_id'] = params.channelAccountId;
    if (params.templateId != null) payload['template_id'] = params.templateId;
    if (params.message != null) payload['message'] = params.message;

    final response = await apiClient.postApiConnection(
      url: ApiEndpoints.startConversation,
      params: payload,
    );

    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return ChatConversation.fromJson(data);
  }

  /// Assigns a conversation to an agent or team
  Future<void> assignConversation(int conversationId, AssignConversationParams params) async {
    final payload = <String, dynamic>{};
    if (params.assignedTo != null) payload['assigned_to'] = params.assignedTo;
    if (params.owningTeamId != null) payload['owning_team_id'] = params.owningTeamId;

    await apiClient.postApiConnection(
      url: ApiEndpoints.conversationAssign(conversationId),
      params: payload,
    );
  }

  /// Updates conversation status (open/closed)
  Future<void> updateStatus(int conversationId, String status) async {
    await apiClient.patchApiConnection(
      url: ApiEndpoints.conversationStatus(conversationId),
      params: {'status': status},
    );
  }

  /// Adds an internal yellow note to the thread
  Future<void> addNote(int conversationId, String body) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.conversationNotes(conversationId),
      params: {'body': body},
    );
  }

  /// Deletes an internal note
  Future<void> deleteNote(int conversationId, int noteId) async {
    await apiClient.deleteApiConnection(
      url: ApiEndpoints.conversationNote(conversationId, noteId),
    );
  }

  Future<void> markRead(int conversationId) async {
    try {
      await apiClient.postApiConnection(
        url: ApiEndpoints.conversationRead(conversationId),
        params: const {},
      );
    } catch (_) {}
  }

  Future<void> closeConversation(int conversationId) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.conversationClose(conversationId),
      params: const {},
    );
  }

  Future<int> getUnreadCount() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.unreadCount,
      );
      final resMap = _toMap(response);
      final count = resMap['count'] ?? resMap['data']?['count'];
      return int.tryParse(count.toString()) ?? 0;
    } catch (_) {
      return 0;
    }
  }

  /// Fetches bucketed conversation counts (mine, unassigned, all)
  Future<ConversationCounts> getCounts() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.conversationCounts,
      );
      final resMap = _toMap(response);
      final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
      return ConversationCounts.fromJson(data);
    } catch (_) {
      return const ConversationCounts();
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
