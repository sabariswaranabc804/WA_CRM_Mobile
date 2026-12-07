import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/features/contacts/domain/models/contact.dart';

part 'contacts_controller_state.freezed.dart';

@freezed
abstract class ContactsControllerState with _$ContactsControllerState {
  const ContactsControllerState._();

  const factory ContactsControllerState({
    @Default([]) List<Contact> contacts,
    @Default([]) List<ContactTag> tags,
    String? selectedTagName,
    @Default(true) bool isLoading,
    @Default(false) bool isLoadingMore,
    String? errorMessage,
    @Default('') String searchQuery,
    @Default(0) int totalCount,
  }) = _ContactsControllerState;

  factory ContactsControllerState.initial() => const ContactsControllerState();

  bool get hasMore => contacts.length < totalCount;
}
