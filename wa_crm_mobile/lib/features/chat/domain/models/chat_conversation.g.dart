// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_conversation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatConversation _$ChatConversationFromJson(Map<String, dynamic> json) =>
    _ChatConversation(
      success: json['success'] as bool,
      data:
          (json['data'] as List<dynamic>?)
              ?.map(
                (e) => ChatConversationDataItem.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          const [],
      pagination: json['pagination'] == null
          ? null
          : ChatConversationPagination.fromJson(
              json['pagination'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ChatConversationToJson(_ChatConversation instance) =>
    <String, dynamic>{
      'success': instance.success,
      'data': instance.data,
      'pagination': instance.pagination,
    };

_ChatConversationDataItem _$ChatConversationDataItemFromJson(
  Map<String, dynamic> json,
) => _ChatConversationDataItem(
  id: _stringFromJson(json['id']),
  tenantId: _stringFromJson(json['tenant_id']),
  channelAccountId: _stringFromJson(json['channel_account_id']),
  contactId: _stringFromJson(json['contact_id']),
  channel: json['channel'] as String,
  status: json['status'] as String,
  assignedTo: _nullableStringFromJson(json['assigned_to']),
  lastMessageAt: json['last_message_at'] as String?,
  lastCustomerMessageAt: json['last_customer_message_at'] as String?,
  unreadCount: json['unread_count'] == null ? 0 : asInt(json['unread_count']),
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  owningTeamId: _nullableStringFromJson(json['owning_team_id']),
  previousStatus: json['previous_status'],
  statusChangedBy: json['status_changed_by'],
  statusChangedAt: json['status_changed_at'] as String?,
  assignmentSource: json['assignment_source'] as String?,
  assignedAt: json['assigned_at'] as String?,
  noResponseReassignCount: (json['no_response_reassign_count'] as num?)
      ?.toInt(),
  withinSessionWindow: json['within_session_window'] as bool? ?? false,
  contactName: json['contact_name'] as String?,
  contactPhone: json['contact_phone'] as String?,
  contactEmail: json['contact_email'] as String?,
  contactInstagramHandle: json['contact_instagram_handle'] as String?,
  assignedToName: json['assigned_to_name'] as String?,
  lastMessageBody: json['last_message_body'] as String?,
  lastMessageContentType: json['last_message_content_type'] as String?,
  lastMessageDirection: json['last_message_direction'] as String?,
  lastMessageStatus: json['last_message_status'] as String?,
  messageCount: json['message_count'] == null
      ? 0
      : asInt(json['message_count']),
  responseMode: json['response_mode'] as String?,
  handoffReason: json['handoff_reason'] as String?,
  handoffAt: json['handoff_at'] as String?,
  sessionWindow: json['session_window'] == null
      ? null
      : ChatConversationDataItemSessionWindow.fromJson(
          json['session_window'] as Map<String, dynamic>,
        ),
  fieldAccess: json['field_access'] == null
      ? null
      : ChatConversationDataItemFieldAccess.fromJson(
          json['field_access'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$ChatConversationDataItemToJson(
  _ChatConversationDataItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'tenant_id': instance.tenantId,
  'channel_account_id': instance.channelAccountId,
  'contact_id': instance.contactId,
  'channel': instance.channel,
  'status': instance.status,
  'assigned_to': instance.assignedTo,
  'last_message_at': instance.lastMessageAt,
  'last_customer_message_at': instance.lastCustomerMessageAt,
  'unread_count': instance.unreadCount,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'owning_team_id': instance.owningTeamId,
  'previous_status': instance.previousStatus,
  'status_changed_by': instance.statusChangedBy,
  'status_changed_at': instance.statusChangedAt,
  'assignment_source': instance.assignmentSource,
  'assigned_at': instance.assignedAt,
  'no_response_reassign_count': instance.noResponseReassignCount,
  'within_session_window': instance.withinSessionWindow,
  'contact_name': instance.contactName,
  'contact_phone': instance.contactPhone,
  'contact_email': instance.contactEmail,
  'contact_instagram_handle': instance.contactInstagramHandle,
  'assigned_to_name': instance.assignedToName,
  'last_message_body': instance.lastMessageBody,
  'last_message_content_type': instance.lastMessageContentType,
  'last_message_direction': instance.lastMessageDirection,
  'last_message_status': instance.lastMessageStatus,
  'message_count': instance.messageCount,
  'response_mode': instance.responseMode,
  'handoff_reason': instance.handoffReason,
  'handoff_at': instance.handoffAt,
  'session_window': instance.sessionWindow,
  'field_access': instance.fieldAccess,
};

_ChatConversationDataItemSessionWindow
_$ChatConversationDataItemSessionWindowFromJson(Map<String, dynamic> json) =>
    _ChatConversationDataItemSessionWindow(
      state: json['state'] as String? ?? 'unknown',
      secondsRemaining: (json['seconds_remaining'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ChatConversationDataItemSessionWindowToJson(
  _ChatConversationDataItemSessionWindow instance,
) => <String, dynamic>{
  'state': instance.state,
  'seconds_remaining': instance.secondsRemaining,
};

_ChatConversationDataItemFieldAccess
_$ChatConversationDataItemFieldAccessFromJson(Map<String, dynamic> json) =>
    _ChatConversationDataItemFieldAccess(
      reveal: json['reveal'] as String? ?? 'none',
      revealed: json['revealed'] as bool? ?? false,
      phone: json['phone'] as String? ?? 'full',
      email: json['email'] as String? ?? 'full',
    );

Map<String, dynamic> _$ChatConversationDataItemFieldAccessToJson(
  _ChatConversationDataItemFieldAccess instance,
) => <String, dynamic>{
  'reveal': instance.reveal,
  'revealed': instance.revealed,
  'phone': instance.phone,
  'email': instance.email,
};

_ChatConversationPagination _$ChatConversationPaginationFromJson(
  Map<String, dynamic> json,
) => _ChatConversationPagination(
  page: (json['page'] as num?)?.toInt() ?? 1,
  limit: (json['limit'] as num?)?.toInt() ?? 25,
  total: (json['total'] as num?)?.toInt() ?? 0,
  totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$ChatConversationPaginationToJson(
  _ChatConversationPagination instance,
) => <String, dynamic>{
  'page': instance.page,
  'limit': instance.limit,
  'total': instance.total,
  'totalPages': instance.totalPages,
};
