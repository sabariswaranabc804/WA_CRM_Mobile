import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_params.freezed.dart';
part 'contact_params.g.dart';

@freezed
abstract class ListContactsParams with _$ListContactsParams {
  const factory ListContactsParams({
    String? search,
    String? status,
    @JsonKey(name: 'tag_id') int? tagId,
    @Default(1) int page,
    @Default(30) int limit,
  }) = _ListContactsParams;

  factory ListContactsParams.fromJson(Map<String, dynamic> json) =>
      _$ListContactsParamsFromJson(json);
}

@freezed
abstract class CreateContactParams with _$CreateContactParams {
  const factory CreateContactParams({
    required String phone,
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    String? email,
    @Default([]) List<int> tags,
    @JsonKey(name: 'custom_fields') @Default({}) Map<String, dynamic> customFields,
  }) = _CreateContactParams;

  factory CreateContactParams.fromJson(Map<String, dynamic> json) =>
      _$CreateContactParamsFromJson(json);
}

@freezed
abstract class UpdateContactParams with _$UpdateContactParams {
  const UpdateContactParams._();

  const factory UpdateContactParams({
    @JsonKey(name: 'first_name') String? firstName,
    @JsonKey(name: 'last_name') String? lastName,
    String? phone,
    String? email,
    List<int>? tags,
    @JsonKey(name: 'custom_fields') Map<String, dynamic>? customFields,
  }) = _UpdateContactParams;

  factory UpdateContactParams.fromJson(Map<String, dynamic> json) =>
      _$UpdateContactParamsFromJson(json);

  /// Strips masked or null fields to prevent overwriting server secrets with asterisks
  Map<String, dynamic> toSafePayload() {
    final map = <String, dynamic>{};
    if (firstName != null) map['first_name'] = firstName;
    if (lastName != null) map['last_name'] = lastName;
    if (phone != null && !phone!.contains('*') && phone!.trim().isNotEmpty) {
      map['phone'] = phone!.trim();
    }
    if (email != null && !email!.contains('*') && email!.trim().isNotEmpty) {
      map['email'] = email!.trim();
    }
    if (tags != null) map['tags'] = tags;
    if (customFields != null) map['custom_fields'] = customFields;
    return map;
  }
}
