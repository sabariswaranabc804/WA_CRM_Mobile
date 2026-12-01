import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/network/dio_client.dart';
import 'package:wa_crm_mobile/core/storage/token_storage.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_message.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';

class FakeChatRepository extends ChatRepository {
  FakeChatRepository()
      : super(
          apiClient: ApiClient(
            DioClient(tokenStorage: TokenStorage()).dio,
          ),
        );

  bool failNextSend = false;

  @override
  Future<ChatThreadResponse> getThread({
    required String conversationId,
    int page = 1,
    int limit = 50,
  }) async {
    if (page == 1) {
      return const ChatThreadResponse(
        success: true,
        data: [
          ChatThreadEntry(
            id: '2',
            conversationId: '7',
            direction: 'inbound',
            contentType: 'text',
            body: 'Hello',
            createdAt: '2026-11-30T10:00:00.000Z',
          ),
          ChatThreadEntry(
            id: '3',
            conversationId: '7',
            direction: 'outbound',
            contentType: 'text',
            body: 'Hi there!',
            status: 'read',
            createdAt: '2026-11-30T10:05:00.000Z',
          ),
        ],
        pagination: ChatPagination(page: 1, totalPages: 2, total: 3, limit: 50),
      );
    }

    return const ChatThreadResponse(
      success: true,
      data: [
        ChatThreadEntry(
          id: '1',
          conversationId: '7',
          direction: 'inbound',
          contentType: 'text',
          body: 'Old message from page 2',
          createdAt: '2026-11-29T09:00:00.000Z',
        ),
      ],
      pagination: ChatPagination(page: 2, totalPages: 2, total: 3, limit: 50),
    );
  }

  @override
  Future<ChatConversationDataItem> getConversation(String conversationId) async {
    return const ChatConversationDataItem(
      id: '7',
      tenantId: '5',
      channelAccountId: '4',
      contactId: '10',
      channel: 'whatsapp',
      status: 'open',
      contactName: 'Pugazh',
      withinSessionWindow: true,
    );
  }

  @override
  Future<void> markRead(String conversationId) async {}

  @override
  Future<ChatThreadEntry?> sendTextReply({
    required String conversationId,
    required String body,
  }) async {
    if (failNextSend) {
      throw ApiException('Network failed');
    }
    return ChatThreadEntry(
      id: '99',
      conversationId: conversationId,
      direction: 'outbound',
      senderType: 'agent',
      contentType: 'text',
      body: body,
      status: 'sent',
      createdAt: '2026-11-30T10:10:00.000Z',
    );
  }
}

void main() {
  group('ChatThreadController', () {
    test('loads initial thread, prepends older pages, and handles failed send retry', () async {
      final fakeRepo = FakeChatRepository();
      final container = ProviderContainer(
        overrides: [
          chatRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      addTearDown(container.dispose);

      // Keep provider alive during test
      final sub = container.listen(
        chatThreadControllerProvider('7'),
        (_, _) {},
      );
      addTearDown(sub.close);

      // Wait for initial microtask loadThread
      await Future<void>.delayed(const Duration(milliseconds: 50));

      var state = container.read(chatThreadControllerProvider('7'));
      expect(state.isLoading, isFalse);
      expect(state.entries.map((e) => e.id).toList(), equals(['2', '3']));

      // Load older page -> prepends '1' before ['2', '3']
      await container.read(chatThreadControllerProvider('7').notifier).loadOlderMessages();
      state = container.read(chatThreadControllerProvider('7'));
      expect(state.entries.map((e) => e.id).toList(), equals(['1', '2', '3']));

      // Send failure -> marks optimistic message as failed
      fakeRepo.failNextSend = true;
      await container.read(chatThreadControllerProvider('7').notifier).sendText('Retry me');
      state = container.read(chatThreadControllerProvider('7'));
      final failed = state.entries.last;
      expect(failed.hasFailed, isTrue);
      expect(failed.body, equals('Retry me'));

      // Retry -> replaces failed entry with server entry '99'
      fakeRepo.failNextSend = false;
      await container.read(chatThreadControllerProvider('7').notifier).retryFailedEntry(failed);
      state = container.read(chatThreadControllerProvider('7'));
      expect(state.entries.last.id, equals('99'));
      expect(state.entries.last.hasFailed, isFalse);
    });
  });
}
