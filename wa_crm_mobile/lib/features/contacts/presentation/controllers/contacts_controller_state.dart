import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';

part 'contacts_controller_state.freezed.dart';

@freezed
abstract class ContactsControllerState with _$ContactsControllerState {
  const factory ContactsControllerState({
    @Default([]) List<Contact> contacts,
    @Default([]) List<ContactTag> tags,
    int? selectedTagId,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? errorMessage,
    @Default('') String searchQuery,
    @Default(1) int currentPage,
    @Default(1) int totalPages,
    @Default(0) int totalCount,
  }) = _ContactsControllerState;

  factory ContactsControllerState.initial() => const ContactsControllerState();
}
