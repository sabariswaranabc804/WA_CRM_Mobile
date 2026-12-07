import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_contact_info.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';

part 'chat_thread_state.freezed.dart';

@freezed
abstract class ChatThreadState with _$ChatThreadState {
  const factory ChatThreadState({
    ChatConversationDataItem? conversation,
    @Default([]) List<ChatThreadEntry> entries,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingOlder,
    @Default(false) bool isSending,
    @Default(false) bool isNoteMode,
    @Default(1) int currentPage,
    @Default(1) int totalPages,
    @Default(0) int totalCount,
    ChatContactInfo? contactInfo,
    @Default([]) List<InboxTagOption> availableTags,
    @Default(false) bool isLoadingContact,
    @Default(false) bool isSavingContact,
    String? errorMessage,
  }) = _ChatThreadState;

  factory ChatThreadState.initial() => const ChatThreadState();
}
