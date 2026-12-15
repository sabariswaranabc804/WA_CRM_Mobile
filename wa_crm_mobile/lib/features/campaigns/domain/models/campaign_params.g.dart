// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListCampaignsParams _$ListCampaignsParamsFromJson(Map<String, dynamic> json) =>
    _ListCampaignsParams(
      channel: json['channel'] as String?,
      status: json['status'] as String?,
      limit: (json['limit'] as num?)?.toInt() ?? 50,
      offset: (json['offset'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ListCampaignsParamsToJson(
  _ListCampaignsParams instance,
) => <String, dynamic>{
  'channel': instance.channel,
  'status': instance.status,
  'limit': instance.limit,
  'offset': instance.offset,
};

_CreateCampaignParams _$CreateCampaignParamsFromJson(
  Map<String, dynamic> json,
) => _CreateCampaignParams(
  name: json['name'] as String,
  channel: json['channel'] as String? ?? 'whatsapp',
  channelAccountId: (json['channel_account_id'] as num).toInt(),
  templateId: (json['template_id'] as num).toInt(),
  contactListId: (json['contact_list_id'] as num?)?.toInt(),
  recipientPhones:
      (json['recipient_phones'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  templateVariables:
      (json['template_variables'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  templateParams: json['template_params'] as Map<String, dynamic>? ?? const {},
  scheduledAt: json['scheduled_at'] as String?,
);

Map<String, dynamic> _$CreateCampaignParamsToJson(
  _CreateCampaignParams instance,
) => <String, dynamic>{
  'name': instance.name,
  'channel': instance.channel,
  'channel_account_id': instance.channelAccountId,
  'template_id': instance.templateId,
  'contact_list_id': instance.contactListId,
  'recipient_phones': instance.recipientPhones,
  'template_variables': instance.templateVariables,
  'template_params': instance.templateParams,
  'scheduled_at': instance.scheduledAt,
};
