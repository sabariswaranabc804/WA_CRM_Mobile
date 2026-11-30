import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller_state.dart';

part 'chat_controller.g.dart';

@riverpod
class ChatController extends _$ChatController {
  Timer? _searchDebounce;
  int _requestId = 0;

  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  @override
  ChatControllerState build() {
    ref.onDispose(() {
      _searchDebounce?.cancel();
    });

    Future.microtask(() {
      loadConversations(refresh: true);
    });

    return ChatControllerState.initial();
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

    final params = <String, dynamic>{
      "channel": "whatsapp",
      if (state.selectedTab == 'unread')
        "status": "open"
      else if (state.selectedTab != 'all')
        "assignment": state.selectedTab,
      if (state.searchQuery.isNotEmpty) "search": state.searchQuery,
    };

    try {
      final response = await _repository.listConversations(params: params);
      final unreadCount = await _repository.getUnreadCount();

      // Ignore outdated requests.
      if (requestId != _requestId) return;

      final pagination = response.pagination;

      state = state.copyWith(
        conversations: response.data,
        currentPage: pagination?.page ?? 1,
        totalPages: pagination?.totalPages ?? 1,
        totalCount: pagination?.total ?? response.data.length,
        unreadCount: unreadCount,
        isLoading: false,
        isLoadingMore: false,
        errorMessage: null,
      );
    } catch (e) {
      if (requestId != _requestId) return;

      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: e.toString(),
      );
    }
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

    final params = <String, dynamic>{
      "channel": "whatsapp",
      "page": nextPage,
      if (state.selectedTab == 'unread')
        "status": "open"
      else if (state.selectedTab != 'all')
        "assignment": state.selectedTab,
      if (state.searchQuery.isNotEmpty) "search": state.searchQuery,
    };

    try {
      final response = await _repository.listConversations(params: params);

      if (requestId != _requestId) return;

      // Prevent duplicate conversations.
      final existingIds = state.conversations.map((item) => item.id).toSet();
      final newItems = response.data.where(
        (item) => !existingIds.contains(item.id),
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
      if (requestId != _requestId) return;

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
  // STATUS FILTER
  // -----------------------------------------

  void changeStatus(String status) {
    if (state.selectedStatus == status) return;

    state = state.copyWith(selectedStatus: status, currentPage: 1);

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

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}
