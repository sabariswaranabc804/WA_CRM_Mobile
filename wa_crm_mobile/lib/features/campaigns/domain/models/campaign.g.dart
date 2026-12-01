// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CampaignStats _$CampaignStatsFromJson(Map<String, dynamic> json) =>
    _CampaignStats(
      totalRecipients: json['total_recipients'] == null
          ? 0
          : asInt(json['total_recipients']),
      sentCount: json['sent_count'] == null ? 0 : asInt(json['sent_count']),
      deliveredCount: json['delivered_count'] == null
          ? 0
          : asInt(json['delivered_count']),
      readCount: json['read_count'] == null ? 0 : asInt(json['read_count']),
      failedCount: json['failed_count'] == null
          ? 0
          : asInt(json['failed_count']),
      total: json['total'] == null ? 0 : asInt(json['total']),
      sent: json['sent'] == null ? 0 : asInt(json['sent']),
      delivered: json['delivered'] == null ? 0 : asInt(json['delivered']),
      read: json['read'] == null ? 0 : asInt(json['read']),
      failed: json['failed'] == null ? 0 : asInt(json['failed']),
    );

Map<String, dynamic> _$CampaignStatsToJson(_CampaignStats instance) =>
    <String, dynamic>{
      'total_recipients': instance.totalRecipients,
      'sent_count': instance.sentCount,
      'delivered_count': instance.deliveredCount,
      'read_count': instance.readCount,
      'failed_count': instance.failedCount,
      'total': instance.total,
      'sent': instance.sent,
      'delivered': instance.delivered,
      'read': instance.read,
      'failed': instance.failed,
    };

_Campaign _$CampaignFromJson(Map<String, dynamic> json) => _Campaign(
  id: asInt(json['id']),
  name: json['name'] as String? ?? '',
  channel: json['channel'] as String? ?? 'whatsapp',
  status: json['status'] as String? ?? 'draft',
  templateId: asIntOrNull(json['template_id']),
  templateName: json['template_name'] as String?,
  contactListId: asIntOrNull(json['contact_list_id']),
  contactListName: json['contact_list_name'] as String?,
  channelAccountId: asIntOrNull(json['channel_account_id']),
  totalRecipients: json['total_recipients'] == null
      ? 0
      : asInt(json['total_recipients']),
  sentCount: json['sent_count'] == null ? 0 : asInt(json['sent_count']),
  deliveredCount: json['delivered_count'] == null
      ? 0
      : asInt(json['delivered_count']),
  readCount: json['read_count'] == null ? 0 : asInt(json['read_count']),
  failedCount: json['failed_count'] == null ? 0 : asInt(json['failed_count']),
  templateVariables: json['template_variables'] as List<dynamic>? ?? const [],
  templateParams: json['template_params'] == null
      ? const {}
      : _mapFromJson(json['template_params']),
  scheduledAt: json['scheduled_at'] as String?,
  startedAt: json['started_at'] as String?,
  completedAt: json['completed_at'] as String?,
  createdAt: json['created_at'] as String?,
  stats: json['stats'] == null
      ? null
      : CampaignStats.fromJson(json['stats'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CampaignToJson(_Campaign instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'channel': instance.channel,
  'status': instance.status,
  'template_id': instance.templateId,
  'template_name': instance.templateName,
  'contact_list_id': instance.contactListId,
  'contact_list_name': instance.contactListName,
  'channel_account_id': instance.channelAccountId,
  'total_recipients': instance.totalRecipients,
  'sent_count': instance.sentCount,
  'delivered_count': instance.deliveredCount,
  'read_count': instance.readCount,
  'failed_count': instance.failedCount,
  'template_variables': instance.templateVariables,
  'template_params': instance.templateParams,
  'scheduled_at': instance.scheduledAt,
  'started_at': instance.startedAt,
  'completed_at': instance.completedAt,
  'created_at': instance.createdAt,
  'stats': instance.stats,
};

_CampaignRecipient _$CampaignRecipientFromJson(Map<String, dynamic> json) =>
    _CampaignRecipient(
      id: asInt(json['id']),
      contactId: asIntOrNull(json['contact_id']),
      contactName: json['contactName'] as String?,
      legacyContactName: json['contact_name'] as String?,
      contactPhone: json['contactPhone'] as String?,
      phone: json['phone'] as String?,
      contactEmail: json['contactEmail'] as String?,
      status: json['status'] as String? ?? 'pending',
      messageId: json['message_id'] as String?,
      errorMessage: json['error_message'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$CampaignRecipientToJson(_CampaignRecipient instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contact_id': instance.contactId,
      'contactName': instance.contactName,
      'contact_name': instance.legacyContactName,
      'contactPhone': instance.contactPhone,
      'phone': instance.phone,
      'contactEmail': instance.contactEmail,
      'status': instance.status,
      'message_id': instance.messageId,
      'error_message': instance.errorMessage,
      'created_at': instance.createdAt,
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
