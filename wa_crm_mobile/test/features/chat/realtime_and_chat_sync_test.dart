import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/services/app_version_service.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/campaigns_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/widgets/chat_tile.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/state/contacts_controller_state.dart';
import 'package:wa_crm_mobile/features/home/presentation/screens/home_shell.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/templates_controller.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/state/templates_controller_state.dart';
import 'package:wa_crm_mobile/shared/widgets/app_badge.dart';

class _MockChatRepo extends ChatRepository {
  int unreadCount = 4;
  bool failUnreadCount = false;
  List<ChatConversationDataItem> items;

  _MockChatRepo(this.items) : super(apiClient: ApiClient(Dio()));

  @override
  Future<ChatConversation> listConversations({
    Map<String, dynamic>? params,
  }) async {
    return ChatConversation(
      success: true,
      data: items,
      pagination: ChatConversationPagination(
        page: 1,
        limit: 20,
        total: items.length,
        totalPages: 1,
      ),
    );
  }

  @override
  Future<int> getUnreadCount() async {
    if (failUnreadCount) throw Exception('transient failure');
    return unreadCount;
  }
}

class _StaticChatController extends ChatController {
  final ChatControllerState initialState;
  _StaticChatController(this.initialState);

  @override
  ChatControllerState build() => initialState;

  void setUnread(int count) {
    state = state.copyWith(
      unreadCount: count,
      conversations: [_conv('1', count, 'Hi')],
    );
  }
}

class _StaticSettingsNotifier extends SettingsNotifier {
  @override
  SettingsState build() => const SettingsState(isLoading: false);
}

class _StaticContactsController extends ContactsController {
  @override
  ContactsControllerState build() => const ContactsControllerState();
}

class _StaticSegmentsNotifier extends SegmentsNotifier {
  @override
  SegmentsState build() => const SegmentsState(isLoading: false);
}

class _StaticCampaignsController extends CampaignsController {
  @override
  CampaignsControllerState build() => const CampaignsControllerState();
}

class _StaticTemplatesController extends TemplatesController {
  @override
  TemplatesControllerState build() => const TemplatesControllerState();
}

class _NoopRealtimeService extends RealtimeService {
  _NoopRealtimeService(super.ref);

  @override
  void start() {}

  @override
  void ensureConnected() {}
}

ChatConversationDataItem _conv(
  String id,
  int unread,
  String body, {
  String name = 'Customer',
}) =>
    ChatConversationDataItem(
      id: id,
      tenantId: '5',
      channelAccountId: '4',
      contactId: '10$id',
      channel: 'whatsapp',
      status: 'open',
      contactName: name,
      unreadCount: unread,
      lastMessageBody: body,
      lastMessageContentType: 'text',
      lastMessageAt: '2026-12-01T10:00:00.000Z',
    );

void main() {
  group('Model coercion & RealtimeEvent', () {
    test('parses stringified unread_count and message_count from MSSQL', () {
      final item = ChatConversationDataItem.fromJson({
        'id': 12,
        'tenant_id': 5,
        'channel_account_id': 4,
        'contact_id': 99,
        'channel': 'whatsapp',
        'status': 'open',
        'unread_count': '5',
        'message_count': '14',
      });
      expect(item.unreadCount, 5);
      expect(item.messageCount, 14);
    });

    test('extracts conversationId from direct or nested keys', () {
      const direct = RealtimeEvent(
        event: 'message.received',
        data: {'conversation_id': 42},
      );
      expect(direct.conversationId, '42');

      const nested = RealtimeEvent(
        event: 'message.sent',
        data: {
          'message': {'conversation_id': '99'},
        },
      );
      expect(nested.conversationId, '99');
    });
  });

  group('ChatController instant SSE unread sync', () {
    test('optimistically increments & bumps on SSE, and suppresses active thread',
        () async {
      final sseController = StreamController<RealtimeEvent>.broadcast();
      final repo = _MockChatRepo([
        _conv('1', 3, 'Hello'),
        _conv('2', 1, 'Hey'),
      ]);

      final container = ProviderContainer(
        overrides: [
          chatRepositoryProvider.overrideWithValue(repo),
          realtimeEventsProvider.overrideWith((ref) => sseController.stream),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await sseController.close();
      });

      final sub = container.listen(chatControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(container.read(chatControllerProvider).unreadCount, 4);

      // 1. SSE message.received for background chat '2' increments IMMEDIATELY before HTTP sync
      repo.unreadCount = 5;
      repo.items = [
        _conv('2', 2, 'New ping'),
        _conv('1', 3, 'Hello'),
      ];
      sseController.add(
        const RealtimeEvent(
          event: 'message.received',
          data: {
            'conversation_id': '2',
            'body': 'New ping',
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));

      final immediateState = container.read(chatControllerProvider);
      expect(immediateState.unreadCount, 5);
      expect(immediateState.conversations.first.id, '2');
      expect(immediateState.conversations.first.unreadCount, 2);
      expect(immediateState.conversations.first.lastMessageBody, 'New ping');

      // 2. When chat '2' becomes active thread, incoming SSE does NOT increment unread
      container.read(activeConversationIdProvider.notifier).setActive('2');
      container
          .read(chatControllerProvider.notifier)
          .markConversationReadOptimistic('2');
      expect(container.read(chatControllerProvider).unreadCount, 3);

      sseController.add(
        const RealtimeEvent(
          event: 'message.received',
          data: {
            'conversation_id': '2',
            'body': 'Active chat reply',
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));

      final whileActive = container.read(chatControllerProvider);
      expect(whileActive.unreadCount, 3);
      expect(
        whileActive.conversations.firstWhere((c) => c.id == '2').unreadCount,
        0,
      );
    });

    test(
        'decrements unreadCount for brand-new SSE chat not yet in list and prevents stale refresh bounce',
        () async {
      final sseController = StreamController<RealtimeEvent>.broadcast();
      final repo = _MockChatRepo([
        _conv('1', 3, 'Hello'),
      ])..unreadCount = 3;

      final container = ProviderContainer(
        overrides: [
          chatRepositoryProvider.overrideWithValue(repo),
          realtimeEventsProvider.overrideWith((ref) => sseController.stream),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await sseController.close();
      });

      final sub = container.listen(chatControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(container.read(chatControllerProvider).unreadCount, 3);

      // 1. Brand-new conversation '99' arrives via SSE before listConversations includes it.
      // Simulate server still holding unreadCount = 4 during the read race window.
      repo.unreadCount = 4;
      sseController.add(
        const RealtimeEvent(
          event: 'message.received',
          data: {
            'conversation_id': '99',
            'body': 'Brand new incoming chat',
          },
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(container.read(chatControllerProvider).unreadCount, 4);

      // 2. User opens brand-new conversation '99': markConversationReadOptimistic
      // must decrement ephemeral unread back down from 4 to 3 immediately.
      container.read(activeConversationIdProvider.notifier).setActive('99');
      container
          .read(chatControllerProvider.notifier)
          .markConversationReadOptimistic('99');
      expect(container.read(chatControllerProvider).unreadCount, 3);

      // 3. Even if a debounced silentRefresh fires and gets stale unreadCount = 4
      // before markRead settles on the server, in-flight guard stops badge bounce-back.
      await container.read(chatControllerProvider.notifier).silentRefresh();
      expect(container.read(chatControllerProvider).unreadCount, 3);

      // 4. Once POST /conversations/99/read finishes on server, final sync locks in 3.
      repo.unreadCount = 3;
      repo.items = [
        _conv('1', 3, 'Hello'),
        _conv('99', 0, 'Brand new incoming chat'),
      ];
      await container
          .read(chatControllerProvider.notifier)
          .onServerMarkReadComplete('99');
      expect(container.read(chatControllerProvider).unreadCount, 3);
    });

    test(
        '3 incoming pings decrement cleanly to 0 on commitConversationRead even if unread-count returns null afterward',
        () async {
      final sseController = StreamController<RealtimeEvent>.broadcast();
      final repo = _MockChatRepo([
        _conv('10', 0, 'Older msg'),
      ])..unreadCount = 0;

      final container = ProviderContainer(
        overrides: [
          chatRepositoryProvider.overrideWithValue(repo),
          realtimeEventsProvider.overrideWith((ref) => sseController.stream),
        ],
      );
      addTearDown(() async {
        container.dispose();
        await sseController.close();
      });

      final sub = container.listen(chatControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(container.read(chatControllerProvider).unreadCount, 0);

      // 3 incoming SSE messages arrive -> badge climbs to 3
      repo.unreadCount = 3;
      repo.items = [_conv('10', 3, 'Ping 3')];
      for (var i = 1; i <= 3; i++) {
        sseController.add(
          RealtimeEvent(
            event: 'message.received',
            data: {'conversation_id': '10', 'body': 'Ping $i'},
          ),
        );
      }
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(container.read(chatControllerProvider).unreadCount, 3);

      // User reads conversation '10' via commitConversationRead
      repo.unreadCount = 0;
      repo.items = [_conv('10', 0, 'Ping 3')];
      await container
          .read(chatControllerProvider.notifier)
          .commitConversationRead('10');
      expect(container.read(chatControllerProvider).unreadCount, 0);

      // Even if a subsequent unread-count endpoint fails (tryGetUnreadCount -> null)
      // while all conversations show 0 unread, badge stays at 0 (no stale 3 bounce)
      repo.failUnreadCount = true;
      repo.unreadCount = 3;
      repo.items = [_conv('10', 0, 'Ping 3')];
      await container.read(chatControllerProvider.notifier).silentRefresh();
      expect(container.read(chatControllerProvider).unreadCount, 0);
    });
  });

  group('WhatsApp unread badge widget tests', () {
    testWidgets('ChatTile shows right-side count badge only when unread > 0',
        (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                ChatTile(
                  conversation: _conv('1', 7, 'Unread message', name: 'Asha'),
                  onTap: () {},
                ),
                ChatTile(
                  conversation: _conv('2', 0, 'Read message', name: 'Ravi'),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      );

      expect(find.byType(AppCountBadge), findsOneWidget);
      expect(find.text('7'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ChatTile(
              conversation: _conv('1', 120, 'Many unread', name: 'VIP'),
              onTap: () {},
            ),
          ),
        ),
      );
      expect(find.text('99+'), findsOneWidget);
    });

    testWidgets('HomeShell Chats icon shows badge when unread > 0 and hides at 0',
        (tester) async {
      AppVersionService.autoCheckEnabled = false;
      addTearDown(() => AppVersionService.autoCheckEnabled = true);
      final ctrl = _StaticChatController(
        ChatControllerState(
          isLoading: false,
          unreadCount: 12,
          conversations: [_conv('1', 12, 'Hi')],
        ),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            chatControllerProvider.overrideWith(() => ctrl),
            settingsControllerProvider.overrideWith(_StaticSettingsNotifier.new),
            contactsControllerProvider.overrideWith(_StaticContactsController.new),
            segmentsControllerProvider.overrideWith(_StaticSegmentsNotifier.new),
            campaignsControllerProvider
                .overrideWith(_StaticCampaignsController.new),
            templatesControllerProvider
                .overrideWith(_StaticTemplatesController.new),
            realtimeServiceProvider.overrideWith(_NoopRealtimeService.new),
          ],
          child: const MaterialApp(home: HomeShell()),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('12'),
        ),
        findsOneWidget,
      );

      // Update unread count to 0 dynamically and verify badge hides
      ctrl.setUnread(0);
      await tester.pump();
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text('12'),
        ),
        findsNothing,
      );
    });
  });
}
