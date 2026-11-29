import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/features/contacts/data/contacts_repository.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact_params.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller_state.dart';

part 'contacts_controller.g.dart';

@riverpod
class ContactsController extends _$ContactsController {
  @override
  ContactsControllerState build() {
    loadContacts();
    loadTags();
    return ContactsControllerState.initial();
  }

  ContactsRepository get _repository => ref.read(contactsRepositoryProvider);

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  Future<void> loadTags() async {
    try {
      final tags = await _repository.getTags();
      state = state.copyWith(tags: tags);
    } catch (_) {}
  }

  Future<void> loadContacts({bool refresh = false}) async {
    final page = refresh ? 1 : state.currentPage;

    if (refresh) {
      state = state.copyWith(isLoading: true, errorMessage: null);
    }

    try {
      final response = await _repository.listContacts(
        ListContactsParams(
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          tagId: state.selectedTagId,
          page: page,
          limit: 30,
        ),
      );

      state = state.copyWith(
        contacts: response.data,
        currentPage: response.pagination?.page ?? 1,
        totalPages: response.pagination?.totalPages ?? 1,
        totalCount: response.pagination?.total ?? response.data.length,
        isLoading: false,
        isLoadingMore: false,
        errorMessage: null,
      );
    } on ApiException catch (e) {
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: e.message,
      );
    } catch (e, st) {
      developer.log('Load contacts error: $e', error: e, stackTrace: st, name: 'CONTACTS_CONTROLLER');
      state = state.copyWith(
        isLoading: false,
        isLoadingMore: false,
        errorMessage: 'Unable to load contacts. Please pull down to refresh.',
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || state.isLoading || state.currentPage >= state.totalPages) {
      return;
    }

    state = state.copyWith(isLoadingMore: true);

    try {
      final nextPage = state.currentPage + 1;
      final response = await _repository.listContacts(
        ListContactsParams(
          search: state.searchQuery.isEmpty ? null : state.searchQuery,
          tagId: state.selectedTagId,
          page: nextPage,
          limit: 30,
        ),
      );

      final existingIds = state.contacts.map((c) => c.id).toSet();
      final newItems = response.data.where((c) => !existingIds.contains(c.id)).toList();

      state = state.copyWith(
        contacts: [...state.contacts, ...newItems],
        currentPage: response.pagination?.page ?? nextPage,
        totalPages: response.pagination?.totalPages ?? state.totalPages,
        isLoadingMore: false,
      );
    } catch (_) {
      state = state.copyWith(isLoadingMore: false);
    }
  }

  void selectTag(int? tagId) {
    if (state.selectedTagId == tagId) return;
    state = state.copyWith(selectedTagId: tagId, currentPage: 1);
    loadContacts(refresh: true);
  }

  void search(String query) {
    if (state.searchQuery == query) return;
    state = state.copyWith(searchQuery: query, currentPage: 1);
    loadContacts(refresh: true);
  }

  Future<bool> deleteContact(int id) async {
    try {
      await _repository.deleteContact(id);
      state = state.copyWith(
        contacts: state.contacts.where((c) => c.id != id).toList(),
      );
      return true;
    } catch (e) {
      state = state.copyWith(errorMessage: 'Failed to delete contact: $e');
      return false;
    }
  }
}
