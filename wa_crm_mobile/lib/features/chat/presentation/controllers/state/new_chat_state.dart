import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';

class NewChatState {
  final List<Contact> contacts;
  final int totalCount;
  final bool isLoading;
  final bool isLoadingMore;
  final bool isOpening;
  final String searchQuery;
  final String? errorMessage;

  const NewChatState({
    this.contacts = const [],
    this.totalCount = 0,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.isOpening = false,
    this.searchQuery = '',
    this.errorMessage,
  });

  bool get hasMore => contacts.length < totalCount;

  NewChatState copyWith({
    List<Contact>? contacts,
    int? totalCount,
    bool? isLoading,
    bool? isLoadingMore,
    bool? isOpening,
    String? searchQuery,
    String? errorMessage,
    bool clearError = false,
  }) {
    return NewChatState(
      contacts: contacts ?? this.contacts,
      totalCount: totalCount ?? this.totalCount,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isOpening: isOpening ?? this.isOpening,
      searchQuery: searchQuery ?? this.searchQuery,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class NewChatStartOutcome {
  final ChatConversationDataItem? conversation;
  final bool succeeded;

  const NewChatStartOutcome({
    this.conversation,
    required this.succeeded,
  });
}
