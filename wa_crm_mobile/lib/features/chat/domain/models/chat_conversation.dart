
import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'chat_conversation.freezed.dart';
part 'chat_conversation.g.dart';

// Convert numeric or string IDs into String.
String _stringFromJson(Object? value) => value?.toString() ?? '';

String? _nullableStringFromJson(Object? value) => value?.toString();

ChatConversation ChatConversationModelFromJson(String str) => ChatConversation.fromJson(json.decode(str));


@freezed
abstract class ChatConversation with _$ChatConversation {
  const factory ChatConversation({
    required bool success,
    @Default([]) List<ChatConversationDataItem> data,
    ChatConversationPagination? pagination,
  }) = _ChatConversation;

  factory ChatConversation.fromJson(Map<String, dynamic> json) =>
      _$ChatConversationFromJson(json);
}

@freezed
abstract class ChatConversationDataItem
    with _$ChatConversationDataItem {
  const factory ChatConversationDataItem({
    @JsonKey(fromJson: _stringFromJson)
    required String id,

    @JsonKey(name: 'tenant_id', fromJson: _stringFromJson)
    required String tenantId,

    @JsonKey(name: 'channel_account_id', fromJson: _stringFromJson)
    required String channelAccountId,

    @JsonKey(name: 'contact_id', fromJson: _stringFromJson)
    required String contactId,

    required String channel,
    required String status,

    @JsonKey(name: 'assigned_to', fromJson: _nullableStringFromJson)
    String? assignedTo,

    @JsonKey(name: 'last_message_at')
    String? lastMessageAt,

    @JsonKey(name: 'last_customer_message_at')
    String? lastCustomerMessageAt,

    @JsonKey(name: 'unread_count', fromJson: asInt)
    @Default(0) int unreadCount,

    @JsonKey(name: 'created_at')
    String? createdAt,

    @JsonKey(name: 'updated_at')
    String? updatedAt,

    @JsonKey(name: 'owning_team_id', fromJson: _nullableStringFromJson)
    String? owningTeamId,

    @JsonKey(name: 'previous_status')
    Object? previousStatus,

    @JsonKey(name: 'status_changed_by')
    Object? statusChangedBy,

    @JsonKey(name: 'status_changed_at')
    String? statusChangedAt,

    @JsonKey(name: 'assignment_source')
    String? assignmentSource,

    @JsonKey(name: 'assigned_at')
    String? assignedAt,

    @JsonKey(name: 'no_response_reassign_count')
    int? noResponseReassignCount,

    @JsonKey(name: 'within_session_window')
    @Default(false) bool withinSessionWindow,

    @JsonKey(name: 'contact_name')
    String? contactName,

    @JsonKey(name: 'contact_phone')
    String? contactPhone,

    @JsonKey(name: 'contact_email')
    String? contactEmail,

    @JsonKey(name: 'contact_instagram_handle')
    String? contactInstagramHandle,

    @JsonKey(name: 'assigned_to_name')
    String? assignedToName,

    @JsonKey(name: 'last_message_body')
    String? lastMessageBody,

    @JsonKey(name: 'last_message_content_type')
    String? lastMessageContentType,

    @JsonKey(name: 'last_message_direction')
    String? lastMessageDirection,

    @JsonKey(name: 'last_message_status')
    String? lastMessageStatus,

    @JsonKey(name: 'message_count', fromJson: asInt)
    @Default(0) int messageCount,

    @JsonKey(name: 'response_mode')
    String? responseMode,

    @JsonKey(name: 'handoff_reason')
    String? handoffReason,

    @JsonKey(name: 'handoff_at')
    String? handoffAt,

    @JsonKey(name: 'session_window')
    ChatConversationDataItemSessionWindow? sessionWindow,

    @JsonKey(name: 'field_access')
    ChatConversationDataItemFieldAccess? fieldAccess,
  }) = _ChatConversationDataItem;

  factory ChatConversationDataItem.fromJson(
    Map<String, dynamic> json,
  ) => _$ChatConversationDataItemFromJson(json);
}

@freezed
abstract class ChatConversationDataItemSessionWindow
    with _$ChatConversationDataItemSessionWindow {
  const factory ChatConversationDataItemSessionWindow({
    @Default('unknown') String state,
    @JsonKey(name: 'seconds_remaining')
    @Default(0) int secondsRemaining,
  }) = _ChatConversationDataItemSessionWindow;

  factory ChatConversationDataItemSessionWindow.fromJson(
    Map<String, dynamic> json,
  ) => _$ChatConversationDataItemSessionWindowFromJson(json);
}

@freezed
abstract class ChatConversationDataItemFieldAccess
    with _$ChatConversationDataItemFieldAccess {
  const factory ChatConversationDataItemFieldAccess({
    @Default('none') String reveal,
    @Default(false) bool revealed,
    @Default('full') String phone,
    @Default('full') String email,
  }) = _ChatConversationDataItemFieldAccess;

  factory ChatConversationDataItemFieldAccess.fromJson(
    Map<String, dynamic> json,
  ) => _$ChatConversationDataItemFieldAccessFromJson(json);
}

@freezed
abstract class ChatConversationPagination
    with _$ChatConversationPagination {
  const factory ChatConversationPagination({
    @Default(1) int page,
    @Default(25) int limit,
    @Default(0) int total,
    @JsonKey(name: 'totalPages')
    @Default(1) int totalPages,
  }) = _ChatConversationPagination;

  factory ChatConversationPagination.fromJson(
    Map<String, dynamic> json,
  ) => _$ChatConversationPaginationFromJson(json);
}
