import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_conversation.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';

part 'contact.freezed.dart';
part 'contact.g.dart';

@freezed
abstract class ContactTag with _$ContactTag {
  const factory ContactTag({
    @JsonKey(fromJson: asInt) required int id,
    required String name,
    String? color,
  }) = _ContactTag;

  factory ContactTag.fromJson(Map<String, dynamic> json) =>
      _$ContactTagFromJson(json);
}

@freezed
abstract class Contact with _$Contact {
  const Contact._();

  const factory Contact({
    @JsonKey(fromJson: asInt) required int id,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    String? name,
    required String phone,
    String? email,
    @Default('active') String status,
    @JsonKey(name: 'opted_out', fromJson: asBool) @Default(false) bool optedOut,
    @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? channelAccountId,
    @Default([]) List<ContactTag> tags,
    @JsonKey(name: 'custom_fields') @Default({}) Map<String, dynamic> customFields,
    @JsonKey(name: 'field_access') FieldAccessInfo? fieldAccess,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _Contact;

  factory Contact.fromJson(Map<String, dynamic> json) =>
      _$ContactFromJson(json);

  String get displayName {
    if (name != null && name!.trim().isNotEmpty) return name!.trim();
    final parts = [firstName, lastName].where((p) => p != null && p.trim().isNotEmpty).join(' ');
    if (parts.isNotEmpty) return parts;
    return phone;
  }

  bool get isPhoneMasked => phone.contains('*');
  bool get isEmailMasked => email != null && email!.contains('*');
}

@freezed
abstract class ContactsPagedResponse with _$ContactsPagedResponse {
  const factory ContactsPagedResponse({
    @Default([]) List<Contact> data,
    ChatPagination? pagination,
  }) = _ContactsPagedResponse;

  factory ContactsPagedResponse.fromJson(Map<String, dynamic> json) =>
      _$ContactsPagedResponseFromJson(json);
}
