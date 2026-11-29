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
    @JsonKey(name: 'recipient_count', fromJson: asInt) @Default(0) int recipientCount,
    @JsonKey(name: 'filter_rules') FilterRules? filterRules,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _ContactList;

  factory ContactList.fromJson(Map<String, dynamic> json) =>
      _$ContactListFromJson(json);

  bool get isDynamic => type == 'dynamic';
}

@freezed
abstract class SegmentPreview with _$SegmentPreview {
  const factory SegmentPreview({
    @JsonKey(fromJson: asInt) @Default(0) int count,
    @Default([]) List<Map<String, dynamic>> recipients,
  }) = _SegmentPreview;

  factory SegmentPreview.fromJson(Map<String, dynamic> json) =>
      _$SegmentPreviewFromJson(json);
}
