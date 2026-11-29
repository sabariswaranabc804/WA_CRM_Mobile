// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListConversationsParams _$ListConversationsParamsFromJson(
  Map<String, dynamic> json,
) => _ListConversationsParams(
  status: json['status'] as String? ?? 'all',
  channel: json['channel'] as String? ?? 'whatsapp',
  assignedTo: json['assigned_to'] as String?,
  owningTeamId: (json['owning_team_id'] as num?)?.toInt(),
  search: json['search'] as String?,
  page: (json['page'] as num?)?.toInt() ?? 1,
  limit: (json['limit'] as num?)?.toInt() ?? 30,
);

Map<String, dynamic> _$ListConversationsParamsToJson(
  _ListConversationsParams instance,
) => <String, dynamic>{
  'status': instance.status,
  'channel': instance.channel,
  'assigned_to': instance.assignedTo,
  'owning_team_id': instance.owningTeamId,
  'search': instance.search,
  'page': instance.page,
  'limit': instance.limit,
};

_ListMessagesParams _$ListMessagesParamsFromJson(Map<String, dynamic> json) =>
    _ListMessagesParams(
      conversationId: (json['conversationId'] as num).toInt(),
      page: (json['page'] as num?)?.toInt() ?? 1,
      limit: (json['limit'] as num?)?.toInt() ?? 50,
    );

Map<String, dynamic> _$ListMessagesParamsToJson(_ListMessagesParams instance) =>
    <String, dynamic>{
      'conversationId': instance.conversationId,
      'page': instance.page,
      'limit': instance.limit,
    };

_SendReplyParams _$SendReplyParamsFromJson(Map<String, dynamic> json) =>
    _SendReplyParams(
      conversationId: (json['conversationId'] as num).toInt(),
      body: json['body'] as String?,
      templateId: (json['template_id'] as num?)?.toInt(),
      contentType: json['content_type'] as String? ?? 'text',
    );

Map<String, dynamic> _$SendReplyParamsToJson(_SendReplyParams instance) =>
    <String, dynamic>{
      'conversationId': instance.conversationId,
      'body': instance.body,
      'template_id': instance.templateId,
      'content_type': instance.contentType,
    };

_StartConversationParams _$StartConversationParamsFromJson(
  Map<String, dynamic> json,
) => _StartConversationParams(
  contactId: (json['contact_id'] as num?)?.toInt(),
  phone: json['phone'] as String?,
  channelAccountId: (json['channel_account_id'] as num?)?.toInt(),
  templateId: (json['template_id'] as num?)?.toInt(),
  message: json['message'] as String?,
);

Map<String, dynamic> _$StartConversationParamsToJson(
  _StartConversationParams instance,
) => <String, dynamic>{
  'contact_id': instance.contactId,
  'phone': instance.phone,
  'channel_account_id': instance.channelAccountId,
  'template_id': instance.templateId,
  'message': instance.message,
};

_AssignConversationParams _$AssignConversationParamsFromJson(
  Map<String, dynamic> json,
) => _AssignConversationParams(
  assignedTo: (json['assigned_to'] as num?)?.toInt(),
  owningTeamId: (json['owning_team_id'] as num?)?.toInt(),
);

Map<String, dynamic> _$AssignConversationParamsToJson(
  _AssignConversationParams instance,
) => <String, dynamic>{
  'assigned_to': instance.assignedTo,
  'owning_team_id': instance.owningTeamId,
};

_AddNoteParams _$AddNoteParamsFromJson(Map<String, dynamic> json) =>
    _AddNoteParams(body: json['body'] as String);

Map<String, dynamic> _$AddNoteParamsToJson(_AddNoteParams instance) =>
    <String, dynamic>{'body': instance.body};
