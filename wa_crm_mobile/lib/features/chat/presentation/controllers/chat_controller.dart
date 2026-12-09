import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';

part 'chat_controller.g.dart';

@riverpod
class ChatController extends _$ChatController {
  Timer? _searchDebounce;
  Timer? _realtimeRefreshDebounce;
  int _requestId = 0;

  /// Tracks unread increments for newly received chats not yet in page 1 list.
  final Map<String, int> _ephemeralUnreadCounts = {};

  /// Conversations currently executing POST /conversations/:id/read.
  final Set<String> _inFlightReadIds = {};
  final Map<String, Future<void>> _inFlightReadFutures = {};

  /// Short cooldown set after markRead completes to ignore out-of-order HTTP totals.
  final Set<String> _recentlyReadIds = {};
  final Map<String, Timer> _cooldownTimers = {};

  static const Set<String> _refreshEvents = {
    'message.received',
    'message.sent',
    'message.status.updated',
    'conversation.assigned',
    'conversation.status',
    'conversation.tagged',
    'realtime.reconnected',
  };

  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  @override
  ChatControllerState build() {
    ref.onDispose(() {
      _searchDebounce?.cancel();
      _realtimeRefreshDebounce?.cancel();
      for (final t in _cooldownTimers.values) {
        t.cancel();
      }
      _cooldownTimers.clear();
    });

    // Clear stale in-flight flags if user exits a thread before realtime markRead ran.
    ref.listen<String?>(activeConversationIdProvider, (prev, next) {
      if (prev != null &&
          prev != next &&
          !_inFlightReadFutures.containsKey(prev)) {
        _inFlightReadIds.remove(prev);
      }
    });

    ref.listen<AsyncValue<RealtimeEvent>>(realtimeEventsProvider, (_, next) {
      final event = next.asData?.value;
      if (event == null) return;
      if (event.event == 'message.received') {
        _onRealtimeMessageReceived(event);
      }
      if (_refreshEvents.contains(event.event)) {
        _scheduleSilentRefresh();
      }
    });

    Future.microtask(() {
      loadConversations(refresh: true);
    });

    return ChatControllerState.initial();
  }

  /// Applies immediate (0ms) optimistic unread increment & bumps chat row on SSE arrival.
  void _onRealtimeMessageReceived(RealtimeEvent event) {
    final convId = event.conversationId;
    final activeId = ref.read(activeConversationIdProvider);
    final isCurrentlyOpen = convId != null && convId == activeId;

    if (convId != null) {
      if (isCurrentlyOpen) {
        _inFlightReadIds.add(convId);
        _ephemeralUnreadCounts.remove(convId);
      } else {
        // A newer message just arrived, so any prior read cooldown for this chat expires.
        _recentlyReadIds.remove(convId);
        _cooldownTimers.remove(convId)?.cancel();
      }
    }

    final rawMsg = event.data['message'] is Map
        ? Map<String, dynamic>.from(event.data['message'] as Map)
        : event.data;
    final incomingBody = (rawMsg['body'] ??
            rawMsg['text'] ??
            event.data['last_message_body'] ??
            event.data['body'])
        ?.toString();
    final incomingType = (rawMsg['content_type'] ??
            event.data['content_type'] ??
            event.data['last_message_content_type'])
        ?.toString();
    final nowIso = DateTime.now().toUtc().toIso8601String();

    var updatedList = state.conversations;
    if (convId != null) {
      final idx = updatedList.indexWhere((c) => c.id == convId);
      if (idx != -1) {
        final current = updatedList[idx];
        final updatedItem = current.copyWith(
          unreadCount: isCurrentlyOpen ? 0 : current.unreadCount + 1,
          lastMessageBody: (incomingBody != null && incomingBody.isNotEmpty)
              ? incomingBody
              : current.lastMessageBody,
          lastMessageContentType: (incomingType != null && incomingType.isNotEmpty)
              ? incomingType
              : current.lastMessageContentType,
          lastMessageDirection: 'inbound',
          lastMessageAt: nowIso,
        );
        updatedList = [
          updatedItem,
          ...updatedList.where((c) => c.id != convId),
        ];
      } else if (!isCurrentlyOpen) {
        _ephemeralUnreadCounts[convId] =
            (_ephemeralUnreadCounts[convId] ?? 0) + 1;
      }
    }

    state = state.copyWith(
      conversations: updatedList,
      unreadCount: isCurrentlyOpen ? state.unreadCount : state.unreadCount + 1,
    );
  }

  void _scheduleSilentRefresh() {
    _realtimeRefreshDebounce?.cancel();
    _realtimeRefreshDebounce = Timer(const Duration(milliseconds: 120), () {
      if (ref.mounted) {
        silentRefresh();
      }
    });
  }

  Map<String, dynamic> _buildQueryParams({int? page}) {
    return <String, dynamic>{
      'channel': 'whatsapp',
      'page': ?page,
      if (state.selectedTab == 'unread')
        'status': 'open'
      else if (state.selectedTab != 'all')
        'assignment': state.selectedTab,
      if (state.searchQuery.isNotEmpty) 'search': state.searchQuery,
    };
  }

  List<ChatConversationDataItem> _maskActiveConversation(
    List<ChatConversationDataItem> items,
  ) {
    final activeId = ref.read(activeConversationIdProvider);
    for (final item in items) {
      _ephemeralUnreadCounts.remove(item.id);
    }

    return items.map((c) {
      final shouldMaskZero = c.id == activeId ||
          _inFlightReadIds.contains(c.id) ||
          _recentlyReadIds.contains(c.id);
      if (shouldMaskZero && c.unreadCount > 0) {
        return c.copyWith(unreadCount: 0);
      }
      return c;
    }).toList();
  }

  int _resolveTotalUnread(
    int? serverUnread,
    List<ChatConversationDataItem> items, {
    int? totalPages,
  }) {
    final rowSum = items.fold<int>(0, (sum, c) => sum + c.unreadCount);
    final ephemeralSum =
        _ephemeralUnreadCounts.values.fold<int>(0, (sum, v) => sum + v);
    final localSum = rowSum + ephemeralSum;
    final effectivePages = totalPages ?? state.totalPages;
    final isCompleteDefaultView = state.selectedTab == 'all' &&
        state.searchQuery.isEmpty &&
        effectivePages <= 1;

    if (serverUnread == null) {
      if (localSum > 0) return localSum;
      return isCompleteDefaultView ? 0 : state.unreadCount;
    }

    // While markRead is still in flight or within the brief cooldown window,
    // never let a stale pre-read server total bounce the badge back up.
    if (_inFlightReadIds.isNotEmpty || _recentlyReadIds.isNotEmpty) {
      if (serverUnread > localSum && serverUnread > state.unreadCount) {
        return localSum > state.unreadCount ? localSum : state.unreadCount;
      }
      if (localSum > state.unreadCount && serverUnread >= localSum) {
        return serverUnread;
      }
      return serverUnread < state.unreadCount ? serverUnread : state.unreadCount;
    }

    final activeId = ref.read(activeConversationIdProvider);
    if (activeId != null && localSum == 0 && serverUnread > state.unreadCount) {
      return state.unreadCount;
    }

    return serverUnread;
  }

  // -----------------------------------------
  // FIRST PAGE / REFRESH
  // -----------------------------------------

  Future<void> loadConversations({bool refresh = false}) async {
    if (state.isLoading && !refresh) return;

    final requestId = ++_requestId;

    state = state.copyWith(
      isLoading: true,
      isLoadingMore: false,
      errorMessage: null,
      currentPage: refresh ? 1 : state.currentPage,
    );

    try {
      final responseFuture =
          _repository.listConversations(params: _buildQueryParams());
      final unreadFuture = _repository.tryGetUnreadCount();
      final response = await responseFuture;
      final serverUnread = await unreadFuture;

      if (!ref.mounted || requestId != _requestId) return;

      final items = _maskActiveConversation(response.data);
      final pagination = response.pagination;
      final nextTotalPages = pagination?.totalPages ?? 1;

      state = state.copyWith(
        conversations: items,
        currentPage: pagination?.page ?? 1,
        totalPages: nextTotalPages,
        totalCount: pagination?.total ?? items.length,
        unreadCount: _resolveTotalUnread(
          serverUnread,
          items,
          totalPages: nextTotalPages,
        ),
        isLoading: false,
        isLoadingMore: false,
        errorMessage: null,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;

      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: e.toString(),
      );
    }
  }

  /// Background refresh for realtime SSE / resume without showing blocking spinners.
  Future<void> silentRefresh() async {
    final requestId = ++_requestId;
    try {
      final responseFuture =
          _repository.listConversations(params: _buildQueryParams(page: 1));
      final unreadFuture = _repository.tryGetUnreadCount();
      final response = await responseFuture;
      final serverUnread = await unreadFuture;
      if (!ref.mounted || requestId != _requestId) return;

      final freshItems = _maskActiveConversation(response.data);
      final freshIds = freshItems.map((c) => c.id).toSet();

      final tailItems = state.currentPage > 1
          ? state.conversations.where((c) => !freshIds.contains(c.id)).toList()
          : <ChatConversationDataItem>[];

      final merged = _maskActiveConversation([...freshItems, ...tailItems]);
      final pagination = response.pagination;
      final nextTotalPages = pagination?.totalPages ?? state.totalPages;

      state = state.copyWith(
        conversations: merged,
        totalPages: nextTotalPages,
        totalCount: pagination?.total ?? freshItems.length,
        unreadCount: _resolveTotalUnread(
          serverUnread,
          merged,
          totalPages: nextTotalPages,
        ),
        isLoading: false,
        errorMessage: null,
      );
    } catch (_) {
      // Preserve current state on silent refresh errors
    }
  }

  /// Immediately clears a conversation's unread count & decrements global badge.
  void markConversationReadOptimistic(String conversationId) {
    _inFlightReadIds.add(conversationId);
    _recentlyReadIds.remove(conversationId);
    _cooldownTimers.remove(conversationId)?.cancel();

    var removedUnread = 0;
    var rowUpdated = false;

    final updated = state.conversations.map((c) {
      if (c.id == conversationId && c.unreadCount > 0) {
        removedUnread = c.unreadCount;
        rowUpdated = true;
        return c.copyWith(unreadCount: 0);
      }
      return c;
    }).toList();

    final ephemeralRemoved = _ephemeralUnreadCounts.remove(conversationId) ?? 0;
    if (removedUnread == 0 && ephemeralRemoved > 0) {
      removedUnread = ephemeralRemoved;
    }

    if (!rowUpdated && removedUnread == 0) return;

    state = state.copyWith(
      conversations: updated,
      unreadCount: (state.unreadCount - removedUnread).clamp(0, 999999),
    );
  }

  /// Immediately starts POST /conversations/:id/read tracked by ChatController
  /// so navigating back quickly cannot cancel the server read or strand IDs.
  Future<void> commitConversationRead(String conversationId) {
    markConversationReadOptimistic(conversationId);

    final existing = _inFlightReadFutures[conversationId];
    if (existing != null) return existing;

    final future = () async {
      try {
        await _repository.markRead(conversationId);
      } finally {
        _inFlightReadFutures.remove(conversationId);
        if (ref.mounted) {
          await onServerMarkReadComplete(conversationId);
        } else {
          _inFlightReadIds.remove(conversationId);
        }
      }
    }();

    _inFlightReadFutures[conversationId] = future;
    return future;
  }

  /// Called once POST /conversations/:id/read has finished on the backend.
  Future<void> onServerMarkReadComplete(String conversationId) async {
    _inFlightReadIds.remove(conversationId);
    _ephemeralUnreadCounts.remove(conversationId);
    _recentlyReadIds.add(conversationId);
    _cooldownTimers.remove(conversationId)?.cancel();
    _cooldownTimers[conversationId] = Timer(const Duration(seconds: 2), () {
      _recentlyReadIds.remove(conversationId);
      _cooldownTimers.remove(conversationId);
    });

    await silentRefresh();
  }

  /// Optimistically bumps conversation to top & updates snippet immediately on send.
  void onLocalMessageSent(
    String conversationId, {
    required String body,
    required String contentType,
  }) {
    final nowIso = DateTime.now().toUtc().toIso8601String();
    final idx = state.conversations.indexWhere((c) => c.id == conversationId);
    if (idx != -1) {
      final target = state.conversations[idx].copyWith(
        lastMessageBody: body,
        lastMessageContentType: contentType,
        lastMessageDirection: 'outbound',
        lastMessageAt: nowIso,
      );
      final nextList = [
        target,
        ...state.conversations.where((c) => c.id != conversationId),
      ];
      state = state.copyWith(conversations: nextList);
    }
    _scheduleSilentRefresh();
  }

  // -----------------------------------------
  // NEXT PAGE
  // -----------------------------------------

  Future<void> loadMore() async {
    if (state.isLoading ||
        state.isLoadingMore ||
        state.currentPage >= state.totalPages) {
      return;
    }

    final nextPage = state.currentPage + 1;
    final requestId = _requestId;

    state = state.copyWith(isLoadingMore: true, errorMessage: null);

    try {
      final response = await _repository.listConversations(
        params: _buildQueryParams(page: nextPage),
      );

      if (!ref.mounted || requestId != _requestId) return;

      final existingIds = state.conversations.map((item) => item.id).toSet();
      final newItems = _maskActiveConversation(
        response.data.where((item) => !existingIds.contains(item.id)).toList(),
      );

      final pagination = response.pagination;

      state = state.copyWith(
        conversations: [...state.conversations, ...newItems],
        currentPage: pagination?.page ?? nextPage,
        totalPages: pagination?.totalPages ?? state.totalPages,
        totalCount: pagination?.total ?? (state.totalCount + newItems.length),
        isLoadingMore: false,
      );
    } catch (e) {
      if (!ref.mounted || requestId != _requestId) return;

      state = state.copyWith(isLoadingMore: false, errorMessage: e.toString());
    }
  }

  // -----------------------------------------
  // FILTER TAB
  // -----------------------------------------

  void changeTab(String tab) {
    if (state.selectedTab == tab) return;

    state = state.copyWith(selectedTab: tab, currentPage: 1);

    loadConversations(refresh: true);
  }

  // -----------------------------------------
  // SEARCH WITH DEBOUNCE
  // -----------------------------------------

  void search(String query) {
    state = state.copyWith(searchQuery: query, currentPage: 1);

    _searchDebounce?.cancel();

    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      loadConversations(refresh: true);
    });
  }

  // -----------------------------------------
  // CLEAR ERROR
  // -----------------------------------------

  void updateConversationLastMessageStatus(
    String conversationId,
    String? status,
  ) {
    if (status == null || status.isEmpty) return;
    final idx =
        state.conversations.indexWhere((c) => c.id == conversationId);
    if (idx == -1) return;
    final updated = List<ChatConversationDataItem>.from(state.conversations);
    updated[idx] = updated[idx].copyWith(lastMessageStatus: status);
    state = state.copyWith(conversations: updated);
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}
