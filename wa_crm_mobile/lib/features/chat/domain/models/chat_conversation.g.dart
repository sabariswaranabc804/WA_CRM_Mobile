// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_conversation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SessionWindowInfo _$SessionWindowInfoFromJson(Map<String, dynamic> json) =>
    _SessionWindowInfo(
      state: json['state'] as String? ?? 'closed',
      secondsRemaining: json['seconds_remaining'] == null
          ? 0
          : asInt(json['seconds_remaining']),
    );

Map<String, dynamic> _$SessionWindowInfoToJson(_SessionWindowInfo instance) =>
    <String, dynamic>{
      'state': instance.state,
      'seconds_remaining': instance.secondsRemaining,
    };

_FieldAccessInfo _$FieldAccessInfoFromJson(Map<String, dynamic> json) =>
    _FieldAccessInfo(
      reveal: json['reveal'] as String? ?? 'none',
      revealed: json['revealed'] as bool? ?? false,
      phone: json['phone'] as String? ?? 'full',
      email: json['email'] as String? ?? 'full',
    );

Map<String, dynamic> _$FieldAccessInfoToJson(_FieldAccessInfo instance) =>
    <String, dynamic>{
      'reveal': instance.reveal,
      'revealed': instance.revealed,
      'phone': instance.phone,
      'email': instance.email,
    };

_ConversationCounts _$ConversationCountsFromJson(Map<String, dynamic> json) =>
    _ConversationCounts(
      mine: json['mine'] == null ? 0 : asInt(json['mine']),
      unassigned: json['unassigned'] == null ? 0 : asInt(json['unassigned']),
      all: json['all'] == null ? 0 : asInt(json['all']),
    );

Map<String, dynamic> _$ConversationCountsToJson(_ConversationCounts instance) =>
    <String, dynamic>{
      'mine': instance.mine,
      'unassigned': instance.unassigned,
      'all': instance.all,
    };

_ChatConversation _$ChatConversationFromJson(
  Map<String, dynamic> json,
) => _ChatConversation(
  id: asInt(json['id']),
  contactId: asInt(json['contact_id']),
  channel: json['channel'] as String? ?? 'whatsapp',
  status: json['status'] as String? ?? 'open',
  assignedTo: asIntOrNull(json['assigned_to']),
  assignedToName: json['assigned_to_name'] as String?,
  owningTeamId: asIntOrNull(json['owning_team_id']),
  responseMode: json['response_mode'] as String?,
  lastMessageAt: json['last_message_at'] as String?,
  lastCustomerMessageAt: json['last_customer_message_at'] as String?,
  unreadCount: json['unread_count'] == null ? 0 : asInt(json['unread_count']),
  withinSessionWindow: json['within_session_window'] == null
      ? true
      : asBool(json['within_session_window']),
  sessionWindow: json['session_window'] == null
      ? null
      : SessionWindowInfo.fromJson(
          json['session_window'] as Map<String, dynamic>,
        ),
  fieldAccess: json['field_access'] == null
      ? null
      : FieldAccessInfo.fromJson(json['field_access'] as Map<String, dynamic>),
  contactName: json['contact_name'] as String?,
  contactPhone: json['contact_phone'] as String?,
  contactEmail: json['contact_email'] as String?,
  contactInstagramHandle: json['contact_instagram_handle'] as String?,
  lastMessageBody: json['last_message_body'] as String?,
  lastMessageContentType: json['last_message_content_type'] as String?,
  lastMessageDirection: json['last_message_direction'] as String?,
);

Map<String, dynamic> _$ChatConversationToJson(_ChatConversation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contact_id': instance.contactId,
      'channel': instance.channel,
      'status': instance.status,
      'assigned_to': instance.assignedTo,
      'assigned_to_name': instance.assignedToName,
      'owning_team_id': instance.owningTeamId,
      'response_mode': instance.responseMode,
      'last_message_at': instance.lastMessageAt,
      'last_customer_message_at': instance.lastCustomerMessageAt,
      'unread_count': instance.unreadCount,
      'within_session_window': instance.withinSessionWindow,
      'session_window': instance.sessionWindow,
      'field_access': instance.fieldAccess,
      'contact_name': instance.contactName,
      'contact_phone': instance.contactPhone,
      'contact_email': instance.contactEmail,
      'contact_instagram_handle': instance.contactInstagramHandle,
      'last_message_body': instance.lastMessageBody,
      'last_message_content_type': instance.lastMessageContentType,
      'last_message_direction': instance.lastMessageDirection,
    };

_ConversationsPagedResponse _$ConversationsPagedResponseFromJson(
  Map<String, dynamic> json,
) => _ConversationsPagedResponse(
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => ChatConversation.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  pagination: json['pagination'] == null
      ? null
      : ChatPagination.fromJson(json['pagination'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ConversationsPagedResponseToJson(
  _ConversationsPagedResponse instance,
) => <String, dynamic>{
  'data': instance.data,
  'pagination': instance.pagination,
};
