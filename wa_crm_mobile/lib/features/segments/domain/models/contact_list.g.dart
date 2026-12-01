// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FilterCondition _$FilterConditionFromJson(Map<String, dynamic> json) =>
    _FilterCondition(
      field: json['field'] as String,
      operator: json['operator'] as String,
      value: json['value'],
    );

Map<String, dynamic> _$FilterConditionToJson(_FilterCondition instance) =>
    <String, dynamic>{
      'field': instance.field,
      'operator': instance.operator,
      'value': instance.value,
    };

_FilterRules _$FilterRulesFromJson(Map<String, dynamic> json) => _FilterRules(
  operator: json['operator'] as String? ?? 'AND',
  conditions:
      (json['conditions'] as List<dynamic>?)
          ?.map((e) => FilterCondition.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$FilterRulesToJson(_FilterRules instance) =>
    <String, dynamic>{
      'operator': instance.operator,
      'conditions': instance.conditions,
    };

_ContactList _$ContactListFromJson(Map<String, dynamic> json) => _ContactList(
  id: asInt(json['id']),
  name: json['name'] as String,
  type: json['type'] as String? ?? 'static',
  description: json['description'] as String?,
  memberCount: json['member_count'] == null ? 0 : asInt(json['member_count']),
  legacyRecipientCount: json['recipient_count'] == null
      ? 0
      : asInt(json['recipient_count']),
  filterRules: json['filter_rules'] == null
      ? null
      : FilterRules.fromJson(json['filter_rules'] as Map<String, dynamic>),
  createdAt: json['created_at'] as String?,
);

Map<String, dynamic> _$ContactListToJson(_ContactList instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
      'member_count': instance.memberCount,
      'recipient_count': instance.legacyRecipientCount,
      'filter_rules': instance.filterRules,
      'created_at': instance.createdAt,
    };

_SegmentPreview _$SegmentPreviewFromJson(Map<String, dynamic> json) =>
    _SegmentPreview(
      totalMatched: json['totalMatched'] == null
          ? 0
          : asInt(json['totalMatched']),
      legacyCount: json['count'] == null ? 0 : asInt(json['count']),
      contacts:
          (json['contacts'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      legacyRecipients:
          (json['recipients'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$SegmentPreviewToJson(_SegmentPreview instance) =>
    <String, dynamic>{
      'totalMatched': instance.totalMatched,
      'count': instance.legacyCount,
      'contacts': instance.contacts,
      'recipients': instance.legacyRecipients,
    };
