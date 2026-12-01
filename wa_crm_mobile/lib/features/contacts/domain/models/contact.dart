import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'contact.freezed.dart';
part 'contact.g.dart';

String _stringFromJson(Object? value) => value?.toString() ?? '';

Map<String, dynamic> _mapFromJson(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  return const {};
}

ContactFieldAccess? _fieldAccessFromJson(Object? value) {
  if (value is Map<String, dynamic>) return ContactFieldAccess.fromJson(value);
  if (value is Map) {
    return ContactFieldAccess.fromJson(Map<String, dynamic>.from(value));
  }
  return null;
}

List<String> _tagsFromJson(Object? raw) {
  if (raw is! List) return const [];
  final result = <String>[];
  for (final item in raw) {
    if (item is String && item.trim().isNotEmpty) {
      result.add(item.trim());
    } else if (item is Map && item['name'] != null) {
      final name = item['name'].toString().trim();
      if (name.isNotEmpty) result.add(name);
    }
  }
  return result;
}

@freezed
abstract class ContactTag with _$ContactTag {
  const factory ContactTag({
    @JsonKey(fromJson: _stringFromJson) required String id,
    required String name,
    String? color,
  }) = _ContactTag;

  factory ContactTag.fromJson(Map<String, dynamic> json) =>
      _$ContactTagFromJson(json);
}

@freezed
abstract class ContactFieldAccess with _$ContactFieldAccess {
  const factory ContactFieldAccess({
    @Default('none') String reveal,
    @Default(false) bool revealed,
    @Default('full') String phone,
    @Default('full') String email,
  }) = _ContactFieldAccess;

  factory ContactFieldAccess.fromJson(Map<String, dynamic> json) =>
      _$ContactFieldAccessFromJson(json);
}

@freezed
abstract class Contact with _$Contact {
  const Contact._();

  const factory Contact({
    @JsonKey(fromJson: _stringFromJson) required String id,
    @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)
    @Default('')
    String tenantId,
    @JsonKey(name: 'full_name') String? fullName,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    String? name,
    @Default('') String phone,
    String? email,
    @JsonKey(name: 'instagram_handle') String? instagramHandle,
    @JsonKey(name: 'opted_out_whatsapp', fromJson: asBool)
    @Default(false)
    bool optedOutWhatsapp,
    @JsonKey(name: 'opted_out', fromJson: asBool)
    @Default(false)
    bool optedOutLegacy,
    @JsonKey(name: 'is_active', fromJson: asBool)
    @Default(true)
    bool isActive,
    @JsonKey(fromJson: _tagsFromJson) @Default([]) List<String> tags,
    @JsonKey(fromJson: _mapFromJson) @Default({}) Map<String, dynamic> attributes,
    @JsonKey(name: 'field_access', fromJson: _fieldAccessFromJson)
    ContactFieldAccess? fieldAccess,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _Contact;

  factory Contact.fromJson(Map<String, dynamic> json) =>
      _$ContactFromJson(json);

  bool get optedOut => optedOutWhatsapp || optedOutLegacy;

  String get displayName {
    if (fullName != null && fullName!.trim().isNotEmpty) {
      return fullName!.trim();
    }
    if (name != null && name!.trim().isNotEmpty) return name!.trim();
    final parts = [firstName, lastName]
        .where((p) => p != null && p.trim().isNotEmpty)
        .join(' ');
    if (parts.isNotEmpty) return parts;
    return phone.isNotEmpty ? phone : 'Unnamed';
  }

  bool get isPhoneHidden => fieldAccess?.phone == 'hidden';
  bool get isEmailHidden => fieldAccess?.email == 'hidden';
  bool get isPhoneMasked =>
      phone.contains('*') || fieldAccess?.phone == 'masked';
  bool get isEmailMasked =>
      (email != null && email!.contains('*')) ||
      fieldAccess?.email == 'masked';
}

@freezed
abstract class ContactsPagedResponse with _$ContactsPagedResponse {
  const factory ContactsPagedResponse({
    @Default([]) List<Contact> contacts,
    @Default(0) int total,
    @Default(15) int limit,
    @Default(0) int offset,
  }) = _ContactsPagedResponse;

  factory ContactsPagedResponse.fromJson(Map<String, dynamic> json) =>
      _$ContactsPagedResponseFromJson(json);
}
