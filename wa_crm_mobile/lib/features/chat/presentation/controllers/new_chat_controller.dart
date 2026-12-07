import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/utils/debouncer.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/new_chat_state.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';

export 'package:wa_crm_mobile/features/chat/presentation/controllers/state/new_chat_state.dart';

class NewChatController extends Notifier<NewChatState> {
  static const int _pageSize = 40;
  final Debouncer _debouncer = Debouncer(const Duration(milliseconds: 320));
  int _requestId = 0;

  @override
  NewChatState build() {
    ref.onDispose(_debouncer.dispose);
    Future.microtask(() => loadContacts());
    return const NewChatState(isLoading: true);
  }

  ContactsRepository get _contactsRepo => ref.read(contactsRepositoryProvider);
  ChatRepository get _chatRepo => ref.read(chatRepositoryProvider);

  Future<void> loadContacts() async {
    final reqId = ++_requestId;
    state = state.copyWith(
      isLoading: true,
      isLoadingMore: false,
      clearError: true,
    );

    try {
      final paged = await _contactsRepo.listContacts(
        ListContactsParams(
          limit: _pageSize,
          offset: 0,
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
        ),
      );
      if (!ref.mounted || reqId != _requestId) return;

      state = state.copyWith(
        contacts: paged.contacts,
        totalCount: paged.total > 0 ? paged.total : paged.contacts.length,
        isLoading: false,
      );
    } catch (e) {
      if (!ref.mounted || reqId != _requestId) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage:
            e is ApiException ? e.message : 'Unable to load contacts.',
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    final reqId = _requestId;
    state = state.copyWith(isLoadingMore: true);

    try {
      final paged = await _contactsRepo.listContacts(
        ListContactsParams(
          limit: _pageSize,
          offset: state.contacts.length,
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
        ),
      );
      if (!ref.mounted || reqId != _requestId) return;

      final existingIds = state.contacts.map((c) => c.id).toSet();
      final nextItems = paged.contacts
          .where((c) => !existingIds.contains(c.id))
          .toList();

      state = state.copyWith(
        contacts: [...state.contacts, ...nextItems],
        totalCount: paged.total > 0 ? paged.total : state.totalCount,
        isLoadingMore: false,
      );
    } catch (_) {
      if (!ref.mounted || reqId != _requestId) return;
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void search(String query, {bool immediate = false}) {
    final trimmed = query.trim();
    state = state.copyWith(searchQuery: trimmed);
    if (immediate) {
      _debouncer.dispose();
      loadContacts();
      return;
    }
    _debouncer.run(() {
      if (ref.mounted) loadContacts();
    });
  }

  Future<NewChatStartOutcome> startChat(Contact contact) async {
    if (state.isOpening) {
      return const NewChatStartOutcome(succeeded: false);
    }
    state = state.copyWith(isOpening: true, clearError: true);

    try {
      final conv = await _chatRepo.findOrStartWhatsappConversation(
        contactId: contact.id,
        phone: contact.phone,
      );
      if (!ref.mounted) return const NewChatStartOutcome(succeeded: false);

      ref.read(chatControllerProvider.notifier).silentRefresh();
      state = state.copyWith(isOpening: false);
      return NewChatStartOutcome(conversation: conv, succeeded: true);
    } catch (e) {
      if (!ref.mounted) return const NewChatStartOutcome(succeeded: false);
      state = state.copyWith(
        isOpening: false,
        errorMessage: e is ApiException ? e.message : 'Unable to start chat',
      );
      return const NewChatStartOutcome(succeeded: false);
    }
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }
}

final newChatControllerProvider =
    NotifierProvider.autoDispose<NewChatController, NewChatState>(
  NewChatController.new,
);
