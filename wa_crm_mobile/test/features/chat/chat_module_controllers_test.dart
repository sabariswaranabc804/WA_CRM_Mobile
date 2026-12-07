import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/crm_document.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_template_composer_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/new_chat_controller.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/features/templates/data/templates_repository.dart';
import 'package:wa_crm_mobile/features/templates/domain/models/template.dart';

class _AdapterStub implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;
  _AdapterStub(this.handler);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) =>
      handler(options);

  @override
  void close({bool force = false}) {}
}

class _FakeContactsRepo extends ContactsRepository {
  _FakeContactsRepo() : super(apiClient: ApiClient(Dio()));

  @override
  Future<ContactsPagedResponse> listContacts(ListContactsParams params) async {
    if (params.offset == 0) {
      return ContactsPagedResponse(
        contacts: List.generate(
          40,
          (i) => Contact(id: '${i + 1}', name: 'Contact ${i + 1}', phone: '999000$i'),
        ),
        total: 45,
        limit: params.limit,
        offset: 0,
      );
    }
    return ContactsPagedResponse(
      contacts: List.generate(
        5,
        (i) => Contact(id: '${41 + i}', name: 'Contact ${41 + i}', phone: '999100$i'),
      ),
      total: 45,
      limit: params.limit,
      offset: params.offset,
    );
  }
}

class _FakeChatRepo extends ChatRepository {
  _FakeChatRepo() : super(apiClient: ApiClient(Dio()));

  @override
  Future<ChatConversationDataItem?> findOrStartWhatsappConversation({
    required String contactId,
    required String phone,
  }) async {
    return ChatConversationDataItem(
      id: 'conv-$contactId',
      tenantId: '5',
      channelAccountId: '4',
      contactId: contactId,
      channel: 'whatsapp',
      status: 'open',
      contactName: 'Contact $contactId',
    );
  }
}

class _NoopChatController extends ChatController {
  @override
  ChatControllerState build() => const ChatControllerState(isLoading: false);

  @override
  Future<void> silentRefresh() async {}
}

class _FakeTemplatesRepo extends TemplatesRepository {
  _FakeTemplatesRepo() : super(apiClient: ApiClient(Dio()));

  @override
  Future<List<MessageTemplate>> listTemplates({
    String? channel,
    String? category,
    String? status,
    String? search,
  }) async {
    return const [
      MessageTemplate(
        id: 1,
        name: 'promo_blast',
        category: 'MARKETING',
        status: 'approved',
        body: 'Hi {{1}}!',
      ),
      MessageTemplate(
        id: 2,
        name: 'order_alert',
        category: 'UTILITY',
        status: 'approved',
        body: 'Shipped',
      ),
    ];
  }
}

void main() {
  group('ChatRepository CRM documents', () {
    test('parses GET /crm/documents list payload into CrmDocument models', () async {
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      dio.httpClientAdapter = _AdapterStub((_) async {
        return ResponseBody.fromString(
          jsonEncode({
            'success': true,
            'data': [
              {
                'id': 12,
                'file_name': 'invoice.pdf',
                'file_url': 'https://cdn.example.com/invoice.pdf',
                'file_size': '2048',
              },
            ],
          }),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      final repo = ChatRepository(apiClient: ApiClient(dio));
      final docs = await repo.listCrmDocuments(contactId: '7');

      expect(docs, hasLength(1));
      expect(docs.first, isA<CrmDocument>());
      expect(docs.first.id, '12');
      expect(docs.first.name, 'invoice.pdf');
      expect(docs.first.url, 'https://cdn.example.com/invoice.pdf');
      expect(docs.first.sizeBytes, 2048);
    });
  });

  group('NewChatController pagination & chat resolution', () {
    test('loads first 40 contacts, paginates remaining 5, and resolves conversation', () async {
      final container = ProviderContainer(
        overrides: [
          contactsRepositoryProvider.overrideWithValue(_FakeContactsRepo()),
          chatRepositoryProvider.overrideWithValue(_FakeChatRepo()),
          chatControllerProvider.overrideWith(_NoopChatController.new),
        ],
      );
      addTearDown(container.dispose);

      final sub = container.listen(newChatControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(const Duration(milliseconds: 20));
      var state = container.read(newChatControllerProvider);
      expect(state.contacts.length, 40);
      expect(state.totalCount, 45);
      expect(state.hasMore, isTrue);

      await container.read(newChatControllerProvider.notifier).loadMore();
      state = container.read(newChatControllerProvider);
      expect(state.contacts.length, 45);
      expect(state.hasMore, isFalse);

      final outcome = await container
          .read(newChatControllerProvider.notifier)
          .startChat(state.contacts.last);
      expect(outcome.succeeded, isTrue);
      expect(outcome.conversation?.id, 'conv-45');
    });
  });

  group('ChatTemplateComposerController filtering', () {
    test('loads approved templates and filters by category and search', () async {
      final container = ProviderContainer(
        overrides: [
          templatesRepositoryProvider.overrideWithValue(_FakeTemplatesRepo()),
        ],
      );
      addTearDown(container.dispose);

      final sub = container.listen(chatTemplateComposerControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(
        container.read(chatTemplateComposerControllerProvider).filteredTemplates.length,
        2,
      );

      container
          .read(chatTemplateComposerControllerProvider.notifier)
          .setCategory('UTILITY');
      expect(
        container.read(chatTemplateComposerControllerProvider).filteredTemplates.map((t) => t.name),
        ['order_alert'],
      );

      container
          .read(chatTemplateComposerControllerProvider.notifier)
          .setCategory('all');
      container
          .read(chatTemplateComposerControllerProvider.notifier)
          .setSearch('promo');
      expect(
        container.read(chatTemplateComposerControllerProvider).filteredTemplates.map((t) => t.name),
        ['promo_blast'],
      );
    });
  });
}
