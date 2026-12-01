import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_params.freezed.dart';
part 'contact_params.g.dart';

@freezed
abstract class ListContactsParams with _$ListContactsParams {
  const factory ListContactsParams({
    String? search,
    String? tag,
    @Default(15) int limit,
    @Default(0) int offset,
  }) = _ListContactsParams;

  factory ListContactsParams.fromJson(Map<String, dynamic> json) =>
      _$ListContactsParamsFromJson(json);
}

@freezed
abstract class CreateContactParams with _$CreateContactParams {
  const CreateContactParams._();

  const factory CreateContactParams({
    @JsonKey(name: 'full_name') required String fullName,
    String? phone,
    String? email,
    @JsonKey(name: 'instagram_handle') String? instagramHandle,
    @Default([]) List<String> tags,
  }) = _CreateContactParams;

  factory CreateContactParams.fromJson(Map<String, dynamic> json) =>
      _$CreateContactParamsFromJson(json);

  Map<String, dynamic> toPayload() {
    return <String, dynamic>{
      'full_name': fullName.trim(),
      if (phone != null && phone!.trim().isNotEmpty) 'phone': phone!.trim(),
      if (email != null && email!.trim().isNotEmpty) 'email': email!.trim(),
      if (instagramHandle != null && instagramHandle!.trim().isNotEmpty)
        'instagram_handle': instagramHandle!.trim(),
      if (tags.isNotEmpty) 'tags': tags,
    };
  }
}

@freezed
abstract class UpdateContactParams with _$UpdateContactParams {
  const UpdateContactParams._();

  const factory UpdateContactParams({
    @JsonKey(name: 'full_name') String? fullName,
    String? phone,
    String? email,
    @JsonKey(name: 'instagram_handle') String? instagramHandle,
    List<String>? tags,
  }) = _UpdateContactParams;

  factory UpdateContactParams.fromJson(Map<String, dynamic> json) =>
      _$UpdateContactParamsFromJson(json);

  /// Strips masked or empty values so field-security hidden/masked fields are never overwritten.
  Map<String, dynamic> toSafePayload() {
    final map = <String, dynamic>{};
    if (fullName != null && fullName!.trim().isNotEmpty) {
      map['full_name'] = fullName!.trim();
    }
    if (phone != null && !phone!.contains('*') && phone!.trim().isNotEmpty) {
      map['phone'] = phone!.trim();
    }
    if (email != null && !email!.contains('*') && email!.trim().isNotEmpty) {
      map['email'] = email!.trim();
    }
    if (instagramHandle != null) {
      map['instagram_handle'] = instagramHandle!.trim();
    }
    if (tags != null) map['tags'] = tags;
    return map;
  }
}
