import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'crm_lead_model.freezed.dart';
part 'crm_lead_model.g.dart';

String _stringFromJson(Object? value) => value?.toString() ?? '';
String? _nullableStringFromJson(Object? value) => value?.toString();
int? _nullableIntFromJson(Object? value) => value == null ? null : asInt(value);

Map<String, int> _statusMapFromJson(Object? value) {
  final map = <String, int>{};
  if (value is Map) {
    value.forEach((k, v) {
      map[k.toString()] = asInt(v);
    });
  }
  return map;
}

@freezed
abstract class CrmLead with _$CrmLead {
  const factory CrmLead({
    @JsonKey(fromJson: _stringFromJson) required String id,
    @Default('Unnamed lead') String name,
    @JsonKey(fromJson: _nullableStringFromJson) String? reference,
    @JsonKey(fromJson: _nullableStringFromJson) String? phone,
    @JsonKey(fromJson: _nullableStringFromJson) String? email,
    @JsonKey(fromJson: _nullableStringFromJson) String? company,
    @JsonKey(fromJson: _nullableStringFromJson) String? industry,
    @JsonKey(fromJson: _nullableStringFromJson) String? location,
    @JsonKey(fromJson: _nullableStringFromJson) String? source,
    @Default('new') String status,
    @JsonKey(fromJson: asInt) @Default(0) int score,
    @JsonKey(name: 'owner_id', fromJson: _nullableStringFromJson)
    String? ownerId,
    @JsonKey(name: 'owner_name', fromJson: _nullableStringFromJson)
    String? ownerName,
    @JsonKey(name: 'estimated_value_paise', fromJson: _nullableIntFromJson)
    int? estimatedValuePaise,
    @JsonKey(name: 'next_follow_up_at', fromJson: _nullableStringFromJson)
    String? nextFollowUpAt,
    @JsonKey(fromJson: _nullableStringFromJson) String? notes,
    @JsonKey(name: 'converted_deal_id', fromJson: _nullableStringFromJson)
    String? convertedDealId,
    @JsonKey(name: 'converted_at', fromJson: _nullableStringFromJson)
    String? convertedAt,
    @JsonKey(name: 'deal_title', fromJson: _nullableStringFromJson)
    String? dealTitle,
    @JsonKey(name: 'deal_status', fromJson: _nullableStringFromJson)
    String? dealStatus,
    @JsonKey(name: 'created_at', fromJson: _nullableStringFromJson)
    String? createdAt,
  }) = _CrmLead;

  factory CrmLead.fromJson(Map<String, dynamic> json) =>
      _$CrmLeadFromJson(json);
}

@freezed
abstract class CrmLeadsStats with _$CrmLeadsStats {
  const CrmLeadsStats._();

  const factory CrmLeadsStats({
    @JsonKey(fromJson: asInt) @Default(0) int total,
    @JsonKey(name: 'created_this_month', fromJson: asInt)
    @Default(0)
    int createdThisMonth,
    @JsonKey(name: 'converted_this_month', fromJson: asInt)
    @Default(0)
    int convertedThisMonth,
    @JsonKey(fromJson: asInt) @Default(0) int won,
    @JsonKey(fromJson: asInt) @Default(0) int lost,
    @JsonKey(name: 'by_status', fromJson: _statusMapFromJson)
    @Default({})
    Map<String, int> byStatus,
  }) = _CrmLeadsStats;

  factory CrmLeadsStats.fromJson(Map<String, dynamic> json) =>
      _$CrmLeadsStatsFromJson(json);

  int countFor(String status) => byStatus[status] ?? 0;
}

class CrmLeadsPage {
  final List<CrmLead> items;
  final int total;
  final bool hasMore;

  const CrmLeadsPage({
    required this.items,
    required this.total,
    required this.hasMore,
  });
}

class CrmLeadMutationResult {
  final CrmLead lead;
  final int duplicateCount;

  const CrmLeadMutationResult({
    required this.lead,
    this.duplicateCount = 0,
  });
}

class CrmLeadOwnerOption {
  final String id;
  final String name;

  const CrmLeadOwnerOption({required this.id, required this.name});
}
