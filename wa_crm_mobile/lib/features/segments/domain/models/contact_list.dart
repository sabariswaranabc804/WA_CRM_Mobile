import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'contact_list.freezed.dart';
part 'contact_list.g.dart';

@freezed
abstract class FilterCondition with _$FilterCondition {
  const factory FilterCondition({
    required String field,
    required String operator,
    required dynamic value,
  }) = _FilterCondition;

  factory FilterCondition.fromJson(Map<String, dynamic> json) =>
      _$FilterConditionFromJson(json);
}

@freezed
abstract class FilterRules with _$FilterRules {
  const factory FilterRules({
    @Default('AND') String operator,
    @Default([]) List<FilterCondition> conditions,
  }) = _FilterRules;

  factory FilterRules.fromJson(Map<String, dynamic> json) =>
      _$FilterRulesFromJson(json);
}

@freezed
abstract class ContactList with _$ContactList {
  const ContactList._();

  const factory ContactList({
    @JsonKey(fromJson: asInt) required int id,
    required String name,
    @Default('static') String type,
    String? description,
    @JsonKey(name: 'member_count', fromJson: asInt)
    @Default(0)
    int memberCount,
    @JsonKey(name: 'recipient_count', fromJson: asInt)
    @Default(0)
    int legacyRecipientCount,
    @JsonKey(name: 'filter_rules') FilterRules? filterRules,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _ContactList;

  factory ContactList.fromJson(Map<String, dynamic> json) =>
      _$ContactListFromJson(json);

  bool get isDynamic => type == 'dynamic';
  int get recipientCount => memberCount > 0 ? memberCount : legacyRecipientCount;
}

@freezed
abstract class SegmentPreview with _$SegmentPreview {
  const SegmentPreview._();

  const factory SegmentPreview({
    @JsonKey(name: 'totalMatched', fromJson: asInt)
    @Default(0)
    int totalMatched,
    @JsonKey(name: 'count', fromJson: asInt)
    @Default(0)
    int legacyCount,
    @Default([]) List<Map<String, dynamic>> contacts,
    @JsonKey(name: 'recipients')
    @Default([])
    List<Map<String, dynamic>> legacyRecipients,
  }) = _SegmentPreview;

  factory SegmentPreview.fromJson(Map<String, dynamic> json) =>
      _$SegmentPreviewFromJson(json);

  int get count => totalMatched > 0 ? totalMatched : legacyCount;
  List<Map<String, dynamic>> get recipients =>
      contacts.isNotEmpty ? contacts : legacyRecipients;
}
