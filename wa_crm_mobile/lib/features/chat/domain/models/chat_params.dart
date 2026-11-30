import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_params.freezed.dart';
part 'chat_params.g.dart';

// @freezed
// abstract class ListConversationsParams with _$ListConversationsParams {
//   const factory ListConversationsParams({
//     @Default('all') String status,
//     @Default('whatsapp') String channel,
//     @JsonKey(name: 'assigned_to') String? assignedTo,
//     @JsonKey(name: 'owning_team_id') int? owningTeamId,
//     String? search,
//     @Default(1) int page,
//     @Default(30) int limit,
//   }) = _ListConversationsParams;

//   factory ListConversationsParams.fromJson(Map<String, dynamic> json) =>
//       _$ListConversationsParamsFromJson(json);
// }

@freezed
abstract class ListMessagesParams with _$ListMessagesParams {
  const factory ListMessagesParams({
    required int conversationId,
    @Default(1) int page,
    @Default(50) int limit,
  }) = _ListMessagesParams;

  factory ListMessagesParams.fromJson(Map<String, dynamic> json) =>
      _$ListMessagesParamsFromJson(json);
}

@freezed
abstract class SendReplyParams with _$SendReplyParams {
  const factory SendReplyParams({
    required int conversationId,
    String? body,
    @JsonKey(name: 'template_id') int? templateId,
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
    @JsonKey(name: 'assigned_to') int? assignedTo,
    @JsonKey(name: 'owning_team_id') int? owningTeamId,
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
