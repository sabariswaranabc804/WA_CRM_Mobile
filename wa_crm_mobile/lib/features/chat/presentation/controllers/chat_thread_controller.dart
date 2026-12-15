import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/crm_document.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_thread_state.dart';

part 'chat_thread_controller.g.dart';

class ActiveConversationIdNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void setActive(String? id) => state = id;

  void clearIfMatches(String id) {
    if (state == id) state = null;
  }
}

final activeConversationIdProvider =
    NotifierProvider<ActiveConversationIdNotifier, String?>(
  ActiveConversationIdNotifier.new,
);

/// Fetches CRM documents for a contact via [ChatRepository].
final crmDocumentsProvider = FutureProvider.autoDispose
    .family<List<CrmDocument>, String>((ref, contactId) async {
  try {
    return await ref
        .read(chatRepositoryProvider)
        .listCrmDocuments(contactId: contactId);
  } catch (_) {
    return const <CrmDocument>[];
  }
});

@riverpod
class ChatThreadController extends _$ChatThreadController {
  int _requestId = 0;
  static const int _pageSize = 50;

  ChatRepository get _repository => ref.read(chatRepositoryProvider);

  @override
  ChatThreadState build(String conversationId) {
    final activeNotifier = ref.read(activeConversationIdProvider.notifier);

    ref.onDispose(() {
      Future.microtask(() {
        try {
          activeNotifier.clearIfMatches(conversationId);
        } catch (_) {}
      });
    });

    // Listen for realtime events matching this conversation or SSE reconnect.
    ref.listen<AsyncValue<RealtimeEvent>>(realtimeEventsProvider, (_, next) {
      final event = next.asData?.value;
      if (event == null) return;
      final eventConvId = event.conversationId;
      if (eventConvId == conversationId ||
          event.event == 'realtime.reconnected') {
        _handleRealtimeThreadUpdate(event);
      }
    });

    Future.microtask(() {
      if (!ref.mounted) return;
      activeNotifier.setActive(conversationId);
      ref
          .read(chatControllerProvider.notifier)
          .markConversationReadOptimistic(conversationId);
      loadThread(refresh: true);
    });

    return ChatThreadState.initial();
  }

  Future<void> _handleRealtimeThreadUpdate(RealtimeEvent event) async {
    final isIncoming = event.event == 'message.received' &&
        event.conversationId == conversationId;
    if (isIncoming) {
      unawaited(
        ref
            .read(chatControllerProvider.notifier)
            .commitConversationRead(conversationId),
      );
    }

    await refreshLatest();
  }

  /// Seed conversation header info passed from ChatTile immediately.
  void setInitialConversation(ChatConversationDataItem conversation) {
    if (state.conversation == null) {
      state = state.copyWith(conversation: conversation);
    }
  }

  // -----------------------------------------
  // LOAD LATEST PAGE (PAGE 1)
  // -----------------------------------------

  Future<void> loadThread({bool refresh = false}) async {
    final requestId = ++_requestId;
    final chatNotifier = ref.read(chatControllerProvider.notifier);

    if (refresh && state.entries.isEmpty) {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    // Fire markRead immediately in parallel so fast back-navigation still
    // persists the read state and decrements the Chats badge cleanly.
    if (refresh) {
      unawaited(chatNotifier.commitConversationRead(conversationId));
      final lastMsg = state.entries.isNotEmpty ? state.entries.last : null;
      if (lastMsg != null && lastMsg.isOutbound) {
        chatNotifier.updateConversationLastMessageStatus(
          conversationId,
          lastMsg.status,
        );
      }
    }

    try {
      final threadResponse = await _repository.getThread(
        conversationId: conversationId,
        page: 1,
        limit: _pageSize,
      );

      if (requestId != _requestId) return;

      // Refresh conversation metadata silently (session_window, status, etc.).
      ChatConversationDataItem? updatedConv = state.conversation;
      try {
        updatedConv = await _repository.getConversation(conversationId);
      } catch (_) {}

      if (requestId != _requestId) return;

      final pagination = threadResponse.pagination;
      final failedLocals = state.entries.where((e) => e.isOptimistic && e.hasFailed).toList();

      state = state.copyWith(
        conversation: updatedConv,
        entries: [...threadResponse.data, ...failedLocals],
        currentPage: pagination?.page ?? 1,
        totalPages: pagination?.totalPages ?? 1,
        totalCount: pagination?.total ?? threadResponse.data.length,
        isLoading: false,
        errorMessage: null,
      );
    } catch (e) {
      if (requestId != _requestId) return;
      final msg = e is ApiException ? e.message : e.toString();
      state = state.copyWith(
        isLoading: false,
        errorMessage: msg,
      );
    }
  }

  // -----------------------------------------
  // REFRESH LATEST (REALTIME / POST-SEND)
  // -----------------------------------------

  Future<void> refreshLatest() async {
    if (state.isLoading) return;

    try {
      final response = await _repository.getThread(
        conversationId: conversationId,
        page: 1,
        limit: _pageSize,
      );

      final serverMap = <String, ChatThreadEntry>{
        for (final item in response.data) _entryKey(item): item,
      };

      // Preserve older loaded pages + update statuses of existing entries.
      final updatedExisting = <ChatThreadEntry>[];
      final seenKeys = <String>{};

      for (final existing in state.entries) {
        if (existing.isOptimistic) {
          // Drop queued optimistic items once page 1 reloads; keep failed items for retry.
          if (existing.hasFailed) {
            updatedExisting.add(existing);
          }
          continue;
        }
        final key = _entryKey(existing);
        seenKeys.add(key);
        updatedExisting.add(serverMap[key] ?? existing);
      }

      final brandNew = response.data
          .where((item) => !seenKeys.contains(_entryKey(item)))
          .toList();

      state = state.copyWith(
        entries: [...updatedExisting, ...brandNew],
        totalCount: response.pagination?.total ?? state.totalCount,
      );
    } catch (_) {
      // Ignore silent background refresh errors.
    }
  }

  // -----------------------------------------
  // LOAD OLDER MESSAGES (SCROLL TO TOP)
  // -----------------------------------------

  Future<void> loadOlderMessages() async {
    if (state.isLoading ||
        state.isLoadingOlder ||
        state.currentPage >= state.totalPages) {
      return;
    }

    final nextPage = state.currentPage + 1;
    state = state.copyWith(isLoadingOlder: true);

    try {
      final response = await _repository.getThread(
        conversationId: conversationId,
        page: nextPage,
        limit: _pageSize,
      );

      final existingKeys = state.entries.map(_entryKey).toSet();
      final olderItems = response.data
          .where((item) => !existingKeys.contains(_entryKey(item)))
          .toList();

      final pagination = response.pagination;

      state = state.copyWith(
        entries: [...olderItems, ...state.entries],
        currentPage: pagination?.page ?? nextPage,
        totalPages: pagination?.totalPages ?? state.totalPages,
        totalCount: pagination?.total ?? state.totalCount,
        isLoadingOlder: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingOlder: false,
        errorMessage: e is ApiException ? e.message : e.toString(),
      );
    }
  }

  // -----------------------------------------
  // COMPOSER ACTIONS (TEXT / NOTE / MEDIA / TEMPLATE)
  // -----------------------------------------

  Future<void> sendTextOrNote(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty || state.isSending) return;

    if (state.isNoteMode) {
      await addNote(text);
    } else {
      await sendText(text);
    }
  }

  Future<void> sendText(String text) async {
    final tempId = 'temp_${DateTime.now().microsecondsSinceEpoch}';
    final optimistic = ChatThreadEntry(
      id: tempId,
      conversationId: conversationId,
      entryType: 'message',
      direction: 'outbound',
      senderType: 'agent',
      contentType: 'text',
      body: text,
      status: 'queued',
      createdAt: DateTime.now().toUtc().toIso8601String(),
      isOptimistic: true,
    );

    state = state.copyWith(
      entries: [...state.entries, optimistic],
      isSending: true,
      errorMessage: null,
    );

    try {
      final created = await _repository.sendTextReply(
        conversationId: conversationId,
        body: text,
      );

      if (created != null) {
        _replaceTempEntry(tempId, created);
      } else {
        await refreshLatest();
      }
      state = state.copyWith(isSending: false);
      ref.read(chatControllerProvider.notifier).onLocalMessageSent(
            conversationId,
            body: text,
            contentType: 'text',
          );
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      _markTempFailed(tempId, msg);
      state = state.copyWith(isSending: false, errorMessage: msg);
    }
  }

  Future<void> sendMedia({
    required String filePath,
    required String contentType,
    String? caption,
  }) async {
    if (state.isSending) return;

    final tempId = 'temp_${DateTime.now().microsecondsSinceEpoch}';
    final fileName = filePath.split(RegExp(r'[/\\]')).last;
    final optimistic = ChatThreadEntry(
      id: tempId,
      conversationId: conversationId,
      entryType: 'message',
      direction: 'outbound',
      senderType: 'agent',
      contentType: contentType,
      body: caption?.trim().isNotEmpty == true ? caption!.trim() : null,
      status: 'queued',
      createdAt: DateTime.now().toUtc().toIso8601String(),
      metadata: {
        contentType: {'filename': fileName},
      },
      isOptimistic: true,
      localFilePath: filePath,
    );

    state = state.copyWith(
      entries: [...state.entries, optimistic],
      isSending: true,
      errorMessage: null,
    );

    try {
      final created = await _repository.sendMediaReply(
        conversationId: conversationId,
        filePath: filePath,
        contentType: contentType,
        caption: caption,
      );

      if (created != null) {
        _replaceTempEntry(tempId, created);
      } else {
        await refreshLatest();
      }
      state = state.copyWith(isSending: false);
      ref.read(chatControllerProvider.notifier).onLocalMessageSent(
            conversationId,
            body: caption?.trim().isNotEmpty == true ? caption!.trim() : fileName,
            contentType: contentType,
          );
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      _markTempFailed(tempId, msg);
      state = state.copyWith(isSending: false, errorMessage: msg);
    }
  }

  Future<void> sendTemplate({
    required String templateId,
    required String templateName,
    required String previewBody,
    String? headerType,
    String? headerText,
    String? headerMediaUrl,
    List<String>? bodyValues,
    Map<String, dynamic>? templateParams,
  }) async {
    if (state.isSending) return;

    final tempId = 'temp_${DateTime.now().microsecondsSinceEpoch}';
    final resolvedHeaderType = headerType?.isNotEmpty == true
        ? headerType
        : (headerText != null && headerText.isNotEmpty ? 'TEXT' : null);
    final optimistic = ChatThreadEntry(
      id: tempId,
      conversationId: conversationId,
      entryType: 'message',
      direction: 'outbound',
      senderType: 'agent',
      contentType: 'template',
      body: previewBody,
      templateId: templateId,
      status: 'queued',
      createdAt: DateTime.now().toUtc().toIso8601String(),
      template: ChatTemplatePayload(
        id: templateId,
        name: templateName,
        headerType: resolvedHeaderType,
        headerText: headerText,
        headerMediaUrl: headerMediaUrl,
      ),
      isOptimistic: true,
    );

    state = state.copyWith(
      entries: [...state.entries, optimistic],
      isSending: true,
      errorMessage: null,
    );

    try {
      final created = await _repository.sendTemplateReply(
        conversationId: conversationId,
        templateId: templateId,
        templateBodyValues: bodyValues,
        templateParams: templateParams,
      );

      if (created != null) {
        _replaceTempEntry(tempId, created);
      } else {
        await refreshLatest();
      }
      state = state.copyWith(isSending: false);
      ref.read(chatControllerProvider.notifier).onLocalMessageSent(
            conversationId,
            body: previewBody.trim().isNotEmpty ? previewBody : templateName,
            contentType: 'template',
          );
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      _markTempFailed(tempId, msg);
      state = state.copyWith(isSending: false, errorMessage: msg);
    }
  }

  Future<void> addNote(String text) async {
    final tempId = 'temp_${DateTime.now().microsecondsSinceEpoch}';
    final optimistic = ChatThreadEntry(
      id: tempId,
      conversationId: conversationId,
      entryType: 'note',
      authorName: 'You',
      body: text,
      status: 'queued',
      createdAt: DateTime.now().toUtc().toIso8601String(),
      isOptimistic: true,
    );

    state = state.copyWith(
      entries: [...state.entries, optimistic],
      isSending: true,
      errorMessage: null,
    );

    try {
      final created = await _repository.addNote(
        conversationId: conversationId,
        body: text,
      );

      if (created != null) {
        _replaceTempEntry(tempId, created);
      } else {
        await refreshLatest();
      }
      state = state.copyWith(isSending: false);
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      _markTempFailed(tempId, msg);
      state = state.copyWith(isSending: false, errorMessage: msg);
    }
  }

  Future<void> retryFailedEntry(ChatThreadEntry failedEntry) async {
    state = state.copyWith(
      entries: state.entries.where((e) => e.id != failedEntry.id).toList(),
    );

    if (failedEntry.isNote && failedEntry.body != null) {
      await addNote(failedEntry.body!);
    } else if (failedEntry.localFilePath != null) {
      await sendMedia(
        filePath: failedEntry.localFilePath!,
        contentType: failedEntry.contentType,
        caption: failedEntry.body,
      );
    } else if (failedEntry.body != null) {
      await sendText(failedEntry.body!);
    }
  }

  Future<bool> deleteNote(String noteId) async {
    final prevEntries = state.entries;
    state = state.copyWith(
      entries: prevEntries
          .where((e) => !(e.isNote && e.id == noteId))
          .toList(),
    );

    try {
      await _repository.deleteNote(
        conversationId: conversationId,
        noteId: noteId,
      );
      return true;
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      state = state.copyWith(entries: prevEntries, errorMessage: msg);
      return false;
    }
  }

  // -----------------------------------------
  // CONTACT INFO, TAGS & CLOSE CONVERSATION
  // -----------------------------------------

  Future<void> loadContactInfo() async {
    state = state.copyWith(isLoadingContact: true, errorMessage: null);
    try {
      final infoFuture = _repository.getConversationContact(conversationId);
      final tagsFuture = _repository.listInboxTags();
      final info = await infoFuture;
      final tags = await tagsFuture;
      state = state.copyWith(
        contactInfo: info,
        availableTags: tags,
        isLoadingContact: false,
      );
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      state = state.copyWith(isLoadingContact: false, errorMessage: msg);
    }
  }

  Future<bool> updateContactName(String fullName) async {
    final trimmed = fullName.trim();
    if (trimmed.isEmpty || state.isSavingContact) return false;

    state = state.copyWith(isSavingContact: true, errorMessage: null);
    try {
      final updated = await _repository.updateConversationContact(
        conversationId: conversationId,
        fullName: trimmed,
      );
      final conv = state.conversation;
      state = state.copyWith(
        contactInfo: updated,
        conversation: conv?.copyWith(contactName: updated.fullName ?? trimmed),
        isSavingContact: false,
      );
      ref.read(chatControllerProvider.notifier).loadConversations(refresh: false);
      return true;
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      state = state.copyWith(isSavingContact: false, errorMessage: msg);
      return false;
    }
  }

  Future<bool> updateContactTags(List<String> tags) async {
    if (state.isSavingContact) return false;

    final cleaned = tags.map((t) => t.trim()).where((t) => t.isNotEmpty).toSet().toList();
    state = state.copyWith(isSavingContact: true, errorMessage: null);
    try {
      final updated = await _repository.updateConversationContact(
        conversationId: conversationId,
        tags: cleaned,
      );
      state = state.copyWith(
        contactInfo: updated,
        isSavingContact: false,
      );
      return true;
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      state = state.copyWith(isSavingContact: false, errorMessage: msg);
      return false;
    }
  }

  Future<bool> closeConversation() async {
    try {
      await _repository.closeConversation(conversationId);
      final conv = state.conversation;
      state = state.copyWith(
        conversation: conv?.copyWith(status: 'closed'),
      );
      final chatNotifier = ref.read(chatControllerProvider.notifier);
      chatNotifier.markConversationReadOptimistic(conversationId);
      await chatNotifier.silentRefresh();
      return true;
    } catch (e) {
      final msg = e is ApiException ? e.message : e.toString();
      state = state.copyWith(errorMessage: msg);
      return false;
    }
  }

  Future<String> assignConversation({
    String? assignedTo,
    String? owningTeamId,
    String? expectedAssigneeId,
    String? displayName,
    bool isUnassign = false,
  }) async {
    final msg = await ref.read(chatRepositoryProvider).assignConversation(
          conversationId,
          assignedTo: assignedTo,
          owningTeamId: owningTeamId,
          expectedAssigneeId: expectedAssigneeId,
          isUnassign: isUnassign,
        );
    final conv = state.conversation;
    if (conv != null) {
      state = state.copyWith(
        conversation: conv.copyWith(
          assignedTo: isUnassign ? null : (assignedTo ?? conv.assignedTo),
          assignedToName: isUnassign ? null : displayName,
          owningTeamId: isUnassign ? null : (owningTeamId ?? conv.owningTeamId),
        ),
      );
    }
    return msg;
  }

  void toggleNoteMode() {
    state = state.copyWith(isNoteMode: !state.isNoteMode);
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  void _replaceTempEntry(String tempId, ChatThreadEntry created) {
    final updated = state.entries.map((e) => e.id == tempId ? created : e).toList();
    state = state.copyWith(entries: updated);
  }

  void _markTempFailed(String tempId, String errorMsg) {
    final updated = state.entries
        .map(
          (e) => e.id == tempId
              ? e.copyWith(status: 'failed', errorMessage: errorMsg)
              : e,
        )
        .toList();
    state = state.copyWith(entries: updated);
  }

  String _entryKey(ChatThreadEntry entry) => '${entry.entryType}:${entry.id}';
}

final assignTargetsProvider = FutureProvider.autoDispose<
    ({List<Map<String, dynamic>> users, List<Map<String, dynamic>> teams})>(
  (ref) async {
    final repo = ref.read(chatRepositoryProvider);
    final results = await Future.wait([
      repo.listUsers(),
      repo.listTeams(),
    ]);
    return (users: results[0], teams: results[1]);
  },
);
