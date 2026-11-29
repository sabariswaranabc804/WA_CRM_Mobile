import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';

part 'campaign.freezed.dart';
part 'campaign.g.dart';

@freezed
abstract class CampaignStats with _$CampaignStats {
  const factory CampaignStats({
    @JsonKey(fromJson: asInt) @Default(0) int total,
    @JsonKey(fromJson: asInt) @Default(0) int sent,
    @JsonKey(fromJson: asInt) @Default(0) int delivered,
    @JsonKey(fromJson: asInt) @Default(0) int read,
    @JsonKey(fromJson: asInt) @Default(0) int failed,
  }) = _CampaignStats;

  factory CampaignStats.fromJson(Map<String, dynamic> json) =>
      _$CampaignStatsFromJson(json);
}

@freezed
abstract class Campaign with _$Campaign {
  const Campaign._();

  const factory Campaign({
    @JsonKey(fromJson: asInt) required int id,
    required String name,
    @Default('draft') String status, // 'draft', 'scheduled', 'sending', 'completed', 'paused', 'cancelled'
    @JsonKey(name: 'template_id', fromJson: asIntOrNull) int? templateId,
    @JsonKey(name: 'template_name') String? templateName,
    @JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) int? contactListId,
    @JsonKey(name: 'contact_list_name') String? contactListName,
    @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull) int? channelAccountId,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'stats') CampaignStats? stats,
  }) = _Campaign;

  factory Campaign.fromJson(Map<String, dynamic> json) =>
      _$CampaignFromJson(json);

  bool get isDraft => status == 'draft';
  bool get isSending => status == 'sending';
  bool get isCompleted => status == 'completed';
  bool get isPaused => status == 'paused';
}

@freezed
abstract class CampaignRecipient with _$CampaignRecipient {
  const factory CampaignRecipient({
    @JsonKey(fromJson: asInt) required int id,
    @JsonKey(name: 'contact_id', fromJson: asIntOrNull) int? contactId,
    @JsonKey(name: 'contact_name') String? contactName,
    required String phone,
    @Default('pending') String status, // 'pending', 'sent', 'delivered', 'read', 'failed'
    @JsonKey(name: 'error_message') String? errorMessage,
    @JsonKey(name: 'sent_at') String? sentAt,
    @JsonKey(name: 'delivered_at') String? deliveredAt,
    @JsonKey(name: 'read_at') String? readAt,
  }) = _CampaignRecipient;

  factory CampaignRecipient.fromJson(Map<String, dynamic> json) =>
      _$CampaignRecipientFromJson(json);
}

@freezed
abstract class CampaignsPagedResponse with _$CampaignsPagedResponse {
  const factory CampaignsPagedResponse({
    @Default([]) List<Campaign> data,
    ChatPagination? pagination,
  }) = _CampaignsPagedResponse;

  factory CampaignsPagedResponse.fromJson(Map<String, dynamic> json) =>
      _$CampaignsPagedResponseFromJson(json);
}
