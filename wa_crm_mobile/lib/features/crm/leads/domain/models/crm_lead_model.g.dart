// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crm_lead_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CrmLead _$CrmLeadFromJson(Map<String, dynamic> json) => _CrmLead(
  id: _stringFromJson(json['id']),
  name: json['name'] as String? ?? 'Unnamed lead',
  reference: _nullableStringFromJson(json['reference']),
  phone: _nullableStringFromJson(json['phone']),
  email: _nullableStringFromJson(json['email']),
  company: _nullableStringFromJson(json['company']),
  industry: _nullableStringFromJson(json['industry']),
  location: _nullableStringFromJson(json['location']),
  source: _nullableStringFromJson(json['source']),
  status: json['status'] as String? ?? 'new',
  score: json['score'] == null ? 0 : asInt(json['score']),
  ownerId: _nullableStringFromJson(json['owner_id']),
  ownerName: _nullableStringFromJson(json['owner_name']),
  estimatedValuePaise: _nullableIntFromJson(json['estimated_value_paise']),
  nextFollowUpAt: _nullableStringFromJson(json['next_follow_up_at']),
  notes: _nullableStringFromJson(json['notes']),
  convertedDealId: _nullableStringFromJson(json['converted_deal_id']),
  convertedAt: _nullableStringFromJson(json['converted_at']),
  dealTitle: _nullableStringFromJson(json['deal_title']),
  dealStatus: _nullableStringFromJson(json['deal_status']),
  createdAt: _nullableStringFromJson(json['created_at']),
);

Map<String, dynamic> _$CrmLeadToJson(_CrmLead instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'reference': instance.reference,
  'phone': instance.phone,
  'email': instance.email,
  'company': instance.company,
  'industry': instance.industry,
  'location': instance.location,
  'source': instance.source,
  'status': instance.status,
  'score': instance.score,
  'owner_id': instance.ownerId,
  'owner_name': instance.ownerName,
  'estimated_value_paise': instance.estimatedValuePaise,
  'next_follow_up_at': instance.nextFollowUpAt,
  'notes': instance.notes,
  'converted_deal_id': instance.convertedDealId,
  'converted_at': instance.convertedAt,
  'deal_title': instance.dealTitle,
  'deal_status': instance.dealStatus,
  'created_at': instance.createdAt,
};

_CrmLeadsStats _$CrmLeadsStatsFromJson(Map<String, dynamic> json) =>
    _CrmLeadsStats(
      total: json['total'] == null ? 0 : asInt(json['total']),
      createdThisMonth: json['created_this_month'] == null
          ? 0
          : asInt(json['created_this_month']),
      convertedThisMonth: json['converted_this_month'] == null
          ? 0
          : asInt(json['converted_this_month']),
      won: json['won'] == null ? 0 : asInt(json['won']),
      lost: json['lost'] == null ? 0 : asInt(json['lost']),
      byStatus: json['by_status'] == null
          ? const {}
          : _statusMapFromJson(json['by_status']),
    );

Map<String, dynamic> _$CrmLeadsStatsToJson(_CrmLeadsStats instance) =>
    <String, dynamic>{
      'total': instance.total,
      'created_this_month': instance.createdThisMonth,
      'converted_this_month': instance.convertedThisMonth,
      'won': instance.won,
      'lost': instance.lost,
      'by_status': instance.byStatus,
    };
