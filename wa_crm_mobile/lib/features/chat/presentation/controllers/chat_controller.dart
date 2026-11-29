import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_params.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller_state.dart';

part 'chat_controller.g.dart';

@riverpod
class ChatController extends _$ChatController {
  @override
  ChatControllerState build() {
    _listenToRealtime();
    loadConversations();
    loadCounts();
    return ChatControllerState.initial();
  }

  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  void _listenToRealtime() {
    ref.listen<AsyncValue<RealtimeEvent>>(realtimeEventsProvider, (previous, next) {
      final event = next.asData?.value;
      if (event == null) return;

      switch (event.event) {
        case 'message.received':
          _handleIncomingMessage(event.data);
          break;
        case 'conversation.assigned':
        case 'conversation.status.updated':
          loadConversations(refresh: true);
          loadCounts();
          break;
      }
    });
  }

  void _handleIncomingMessage(Map<String, dynamic> data) {
    try {
      final convId = int.tryParse(data['conversation_id']?.toString() ?? '');
      if (convId == null) return;

      final body = data['body']?.toString();
      final contentType = data['content_type']?.toString();
      final createdAt = data['created_at']?.toString() ?? DateTime.now().toIso8601String();

      final existingIndex = state.conversations.indexWhere((c) => c.id == convId);

      if (existingIndex >= 0) {
        final existing = state.conversations[existingIndex];
        final updated = existing.copyWith(
          lastMessageBody: body ?? existing.lastMessageBody,
          lastMessageContentType: contentType ?? existing.lastMessageContentType,
          lastMessageDirection: 'inbound',
          lastMessageAt: createdAt,
          unreadCount: existing.unreadCount + 1,
        );

        final updatedList = List<ChatConversation>.from(state.conversations);
        updatedList.removeAt(existingIndex);
        updatedList.insert(0, updated);

        state = state.copyWith(
          conversations: updatedList,
          unreadCount: state.unreadCount + 1,
        );
      } else {
        loadConversations(refresh: true);
        loadCounts();
      }
    } catch (e) {
      developer.log('Failed to handle incoming realtime message: $e', name: 'CHAT_CONTROLLER');
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  Future<void> loadCounts() async {
    try {
      final counts = await _repository.getCounts();
      state = state.copyWith(counts: counts);
    } catch (_) {}
  }

  Future<void> markRead(int conversationId) async {
    try {
      await _repository.markRead(conversationId);
      final list = state.conversations.map((c) {
        return c.id == conversationId ? c.copyWith(unreadCount: 0) : c;
      }).toList();
      state = state.copyWith(conversations: list);
    } catch (_) {}
  }

  Future<void> loadConversations({bool refresh = false}) async {
    final page = refresh ? 1 : state.currentPage;

    if (refresh) {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      String? assignedParam;
      if (state.selectedTab == 'mine') {
        assignedParam = 'me';
      } else if (state.selectedTab == 'unassigned') {
        assignedParam = 'unassigned';
      }

      final response = await _repository.listConversations(
        ListConversationsParams(
          status: state.selectedStatus,
          assignedTo: assignedParam,
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          page: page,
          limit: 30,
        ),
      );

      final unread = await _repository.getUnreadCount();

      state = state.copyWith(
        conversations: response.data,
        currentPage: response.pagination?.page ?? 1,
        totalPages: response.pagination?.totalPages ?? 1,
        totalCount: response.pagination?.total ?? response.data.length,
        unreadCount: unread,
        isLoading: false,
        isLoadingMore: false,
        errorMessage: null,
      );
    } on ApiException catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: e.message,
      );
    } catch (e, st) {
      developer.log(
        'Load conversations error: $e',
        error: e,
        stackTrace: st,
        name: 'CHAT_CONTROLLER',
      );
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: 'Unable to load chats. Please pull down to refresh.',
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore ||
        state.isLoading ||
        state.currentPage >= state.totalPages) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    try {
      String? assignedParam;
      if (state.selectedTab == 'mine') {
        assignedParam = 'me';
      } else if (state.selectedTab == 'unassigned') {
        assignedParam = 'unassigned';
      }

      final nextPage = state.currentPage + 1;
      final response = await _repository.listConversations(
        ListConversationsParams(
          status: state.selectedStatus,
          assignedTo: assignedParam,
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          page: nextPage,
          limit: 30,
        ),
      );

      final existingIds = state.conversations.map((c) => c.id).toSet();
      final newItems =
          response.data.where((c) => !existingIds.contains(c.id)).toList();

      state = state.copyWith(
        conversations: [...state.conversations, ...newItems],
        currentPage: response.pagination?.page ?? nextPage,
        totalPages: response.pagination?.totalPages ?? state.totalPages,
        isLoadingMore: false,
      );
    } on ApiException catch (e) {
      state = state.copyWith(isLoadingMore: false, errorMessage: e.message);
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void changeTab(String tab) {
    if (state.selectedTab == tab) return;
    state = state.copyWith(selectedTab: tab, currentPage: 1);
    loadConversations(refresh: true);
  }

  void changeStatus(String status) {
    if (state.selectedStatus == status) return;
    state = state.copyWith(selectedStatus: status, currentPage: 1);
    loadConversations(refresh: true);
  }

  void search(String query) {
    if (state.searchQuery == query) return;
    state = state.copyWith(searchQuery: query, currentPage: 1);
    loadConversations(refresh: true);
  }
}
