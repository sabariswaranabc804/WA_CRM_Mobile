import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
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

  Future<ChatConversation> listConversations({
    required Map<String, dynamic> params,
  }) async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.conversations,
        queryParameters: params,
      );
      developer.log("conversations response: $response");

      final map = _toMap(response);
      return ChatConversation.fromJson(map);
    } catch (e) {
      developer.log("something went wrong in listConversations: $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> startConversation(
    StartConversationParams params,
  ) async {
    try {
      final response = await apiClient.postApiConnection(
        url: ApiEndpoints.startConversation,
        params: params.toJson(),
      );
      return _toMap(response);
    } catch (e) {
      developer.log("something went wrong in startConversation: $e");
      rethrow;
    }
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
