// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListCampaignsParams _$ListCampaignsParamsFromJson(Map<String, dynamic> json) =>
    _ListCampaignsParams(
      status: json['status'] as String?,
      page: (json['page'] as num?)?.toInt() ?? 1,
      limit: (json['limit'] as num?)?.toInt() ?? 20,
    );

Map<String, dynamic> _$ListCampaignsParamsToJson(
  _ListCampaignsParams instance,
) => <String, dynamic>{
  'status': instance.status,
  'page': instance.page,
  'limit': instance.limit,
};

_CreateCampaignParams _$CreateCampaignParamsFromJson(
  Map<String, dynamic> json,
) => _CreateCampaignParams(
  name: json['name'] as String,
  templateId: (json['template_id'] as num).toInt(),
  contactListId: (json['contact_list_id'] as num).toInt(),
  channelAccountId: (json['channel_account_id'] as num?)?.toInt(),
  scheduledAt: json['scheduled_at'] as String?,
  variableMappings:
      (json['variable_mappings'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const {},
);

Map<String, dynamic> _$CreateCampaignParamsToJson(
  _CreateCampaignParams instance,
) => <String, dynamic>{
  'name': instance.name,
  'template_id': instance.templateId,
  'contact_list_id': instance.contactListId,
  'channel_account_id': instance.channelAccountId,
  'scheduled_at': instance.scheduledAt,
  'variable_mappings': instance.variableMappings,
};
