import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/chat/data/chat_repository.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/state/contacts_controller_state.dart';

part 'contacts_controller.g.dart';

@riverpod
class ContactsController extends _$ContactsController {
  Timer? _searchDebounce;
  int _requestId = 0;

  static const int _pageSize = 20;

  ContactsRepository get _repository => ref.read(contactsRepositoryProvider);

  @override
  ContactsControllerState build() {
    ref.onDispose(() {
      _searchDebounce?.cancel();
    });

    Future.microtask(() {
      loadContacts(refresh: true);
      loadTags();
    });

    return ContactsControllerState.initial();
  }

  Future<void> loadTags() async {
    try {
      final tags = await _repository.getTags();
      state = state.copyWith(tags: tags);
    } catch (_) {}
  }

  Future<void> loadContacts({bool refresh = false}) async {
    if (state.isLoading && !refresh && state.contacts.isNotEmpty) return;

    final requestId = ++_requestId;

    state = state.copyWith(
      isLoading: true,
      isLoadingMore: false,
      errorMessage: null,
    );

    try {
      final response = await _repository.listContacts(
        ListContactsParams(
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          tag: state.selectedTagName,
          limit: _pageSize,
          offset: 0,
        ),
      );

      if (requestId != _requestId) return;

      state = state.copyWith(
        contacts: response.contacts,
        totalCount: response.total > 0
            ? response.total
            : response.contacts.length,
        isLoading: false,
        isLoadingMore: false,
        errorMessage: null,
      );
    } catch (e) {
      if (requestId != _requestId) return;
      final msg = e is ApiException
          ? e.message
          : 'Unable to load contacts. Please pull down to refresh.';
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: msg,
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) {
      return;
    }

    final requestId = _requestId;
    state = state.copyWith(isLoadingMore: true);

    try {
      final response = await _repository.listContacts(
        ListContactsParams(
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          tag: state.selectedTagName,
          limit: _pageSize,
          offset: state.contacts.length,
        ),
      );

      if (requestId != _requestId) return;

      final existingIds = state.contacts.map((c) => c.id).toSet();
      final newItems = response.contacts
          .where((c) => !existingIds.contains(c.id))
          .toList();

      state = state.copyWith(
        contacts: [...state.contacts, ...newItems],
        totalCount: response.total > 0 ? response.total : state.totalCount,
        isLoadingMore: false,
      );
    } catch (_) {
      if (requestId != _requestId) return;
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void selectTag(String? tagName) {
    if (state.selectedTagName == tagName) return;
    state = state.copyWith(selectedTagName: tagName);
    loadContacts(refresh: true);
  }

  void search(String query) {
    final trimmed = query.trim();
    if (state.searchQuery == trimmed) return;

    state = state.copyWith(searchQuery: trimmed);
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      loadContacts(refresh: true);
    });
  }

  Future<bool> deleteContact(String id) async {
    try {
      await _repository.deleteContact(id);
      state = state.copyWith(
        contacts: state.contacts.where((c) => c.id != id).toList(),
        totalCount: (state.totalCount - 1).clamp(0, 9999999),
      );
      return true;
    } catch (e) {
      final msg = e is ApiException ? e.message : 'Failed to delete contact';
      state = state.copyWith(errorMessage: msg);
      return false;
    }
  }

  Future<bool> createContact(CreateContactParams params) async {
    await _repository.createContact(params);
    await loadContacts(refresh: true);
    await loadTags();
    return true;
  }

  Future<bool> updateContact(String id, UpdateContactParams params) async {
    await _repository.updateContact(id, params);
    await loadContacts(refresh: true);
    await loadTags();
    return true;
  }

  Future<ChatConversationDataItem?> findExistingWhatsappChat(Contact contact) {
    return ref.read(chatRepositoryProvider).findExistingWhatsappConversation(
          contactId: contact.id,
        );
  }

  Future<ChatConversationDataItem?> startWhatsappChatWithTemplate({
    required Contact contact,
    required String templateId,
    List<String>? templateBodyValues,
    Map<String, dynamic>? templateParams,
  }) {
    return ref.read(chatRepositoryProvider).startWhatsappConversationWithTemplate(
          contactId: contact.id,
          phone: contact.phone,
          templateId: templateId,
          templateBodyValues: templateBodyValues,
          templateParams: templateParams,
        );
  }

  Future<ChatConversationDataItem?> findOrStartWhatsappChat(
    Contact contact,
  ) {
    return ref.read(chatRepositoryProvider).findOrStartWhatsappConversation(
          contactId: contact.id,
          phone: contact.phone,
        );
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}

final contactDetailProvider =
    FutureProvider.autoDispose.family<Contact, String>((ref, contactId) {
  return ref.read(contactsRepositoryProvider).getContact(contactId);
});
