// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CampaignStats _$CampaignStatsFromJson(Map<String, dynamic> json) =>
    _CampaignStats(
      total: json['total'] == null ? 0 : asInt(json['total']),
      sent: json['sent'] == null ? 0 : asInt(json['sent']),
      delivered: json['delivered'] == null ? 0 : asInt(json['delivered']),
      read: json['read'] == null ? 0 : asInt(json['read']),
      failed: json['failed'] == null ? 0 : asInt(json['failed']),
    );

Map<String, dynamic> _$CampaignStatsToJson(_CampaignStats instance) =>
    <String, dynamic>{
      'total': instance.total,
      'sent': instance.sent,
      'delivered': instance.delivered,
      'read': instance.read,
      'failed': instance.failed,
    };

_Campaign _$CampaignFromJson(Map<String, dynamic> json) => _Campaign(
  id: asInt(json['id']),
  name: json['name'] as String,
  status: json['status'] as String? ?? 'draft',
  templateId: asIntOrNull(json['template_id']),
  templateName: json['template_name'] as String?,
  contactListId: asIntOrNull(json['contact_list_id']),
  contactListName: json['contact_list_name'] as String?,
  channelAccountId: asIntOrNull(json['channel_account_id']),
  scheduledAt: json['scheduled_at'] as String?,
  createdAt: json['created_at'] as String?,
  stats: json['stats'] == null
      ? null
      : CampaignStats.fromJson(json['stats'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CampaignToJson(_Campaign instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'status': instance.status,
  'template_id': instance.templateId,
  'template_name': instance.templateName,
  'contact_list_id': instance.contactListId,
  'contact_list_name': instance.contactListName,
  'channel_account_id': instance.channelAccountId,
  'scheduled_at': instance.scheduledAt,
  'created_at': instance.createdAt,
  'stats': instance.stats,
};

_CampaignRecipient _$CampaignRecipientFromJson(Map<String, dynamic> json) =>
    _CampaignRecipient(
      id: asInt(json['id']),
      contactId: asIntOrNull(json['contact_id']),
      contactName: json['contact_name'] as String?,
      phone: json['phone'] as String,
      status: json['status'] as String? ?? 'pending',
      errorMessage: json['error_message'] as String?,
      sentAt: json['sent_at'] as String?,
      deliveredAt: json['delivered_at'] as String?,
      readAt: json['read_at'] as String?,
    );

Map<String, dynamic> _$CampaignRecipientToJson(_CampaignRecipient instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contact_id': instance.contactId,
      'contact_name': instance.contactName,
      'phone': instance.phone,
      'status': instance.status,
      'error_message': instance.errorMessage,
      'sent_at': instance.sentAt,
      'delivered_at': instance.deliveredAt,
      'read_at': instance.readAt,
    };

_CampaignsPagedResponse _$CampaignsPagedResponseFromJson(
  Map<String, dynamic> json,
) => _CampaignsPagedResponse(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Campaign.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  pagination: json['pagination'] == null
      ? null
      : ChatPagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CampaignsPagedResponseToJson(
  _CampaignsPagedResponse instance,
) => <String, dynamic>{
  'data': instance.data,
  'pagination': instance.pagination,
};
