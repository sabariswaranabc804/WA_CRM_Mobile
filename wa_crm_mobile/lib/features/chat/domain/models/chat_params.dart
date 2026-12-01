import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_params.freezed.dart';
part 'chat_params.g.dart';

@freezed
abstract class SendReplyParams with _$SendReplyParams {
  const factory SendReplyParams({
    required String conversationId,
    String? body,
    @JsonKey(name: 'template_id') String? templateId,
    @JsonKey(name: 'template_body_values') List<String>? templateBodyValues,
    @JsonKey(name: 'template_params') Map<String, dynamic>? templateParams,
    @JsonKey(name: 'content_type') @Default('text') String contentType,
  }) = _SendReplyParams;

  factory SendReplyParams.fromJson(Map<String, dynamic> json) =>
      _$SendReplyParamsFromJson(json);
}

@freezed
abstract class StartConversationParams with _$StartConversationParams {
  const factory StartConversationParams({
    @JsonKey(name: 'contact_id') int? contactId,
    String? phone,
    @JsonKey(name: 'channel_account_id') int? channelAccountId,
    @JsonKey(name: 'template_id') int? templateId,
    String? message,
  }) = _StartConversationParams;

  factory StartConversationParams.fromJson(Map<String, dynamic> json) =>
      _$StartConversationParamsFromJson(json);
}

@freezed
abstract class AssignConversationParams with _$AssignConversationParams {
  const factory AssignConversationParams({
    @JsonKey(name: 'assigned_to') String? assignedTo,
    @JsonKey(name: 'owning_team_id') String? owningTeamId,
    @JsonKey(name: 'expected_assignee_id') String? expectedAssigneeId,
  }) = _AssignConversationParams;

  factory AssignConversationParams.fromJson(Map<String, dynamic> json) =>
      _$AssignConversationParamsFromJson(json);
}

@freezed
abstract class AddNoteParams with _$AddNoteParams {
  const factory AddNoteParams({
    required String body,
  }) = _AddNoteParams;

  factory AddNoteParams.fromJson(Map<String, dynamic> json) =>
      _$AddNoteParamsFromJson(json);
}
