import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_contact_info.freezed.dart';
part 'chat_contact_info.g.dart';

String _stringFromJson(Object? value) => value?.toString() ?? '';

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
abstract class InboxTagOption with _$InboxTagOption {
  const factory InboxTagOption({
    @JsonKey(fromJson: _stringFromJson) @Default('') String id,
    @Default('') String name,
    String? color,
  }) = _InboxTagOption;

  factory InboxTagOption.fromJson(Map<String, dynamic> json) =>
      _$InboxTagOptionFromJson(json);
}

@freezed
abstract class ChatContactInfo with _$ChatContactInfo {
  const factory ChatContactInfo({
    @JsonKey(fromJson: _stringFromJson) @Default('') String id,
    @JsonKey(name: 'full_name') String? fullName,
    String? name,
    String? phone,
    String? email,
    @JsonKey(fromJson: _tagsFromJson) @Default([]) List<String> tags,
  }) = _ChatContactInfo;

  factory ChatContactInfo.fromJson(Map<String, dynamic> json) =>
      _$ChatContactInfoFromJson(json);
}
