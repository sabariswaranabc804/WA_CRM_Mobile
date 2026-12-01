import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';
import 'package:wa_crm_mobile/features/chat/domain/models/chat_pagination.dart';

part 'campaign.freezed.dart';
part 'campaign.g.dart';

Map<String, dynamic> _mapFromJson(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) return Map<String, dynamic>.from(value);
  return const {};
}

@freezed
abstract class CampaignStats with _$CampaignStats {
  const CampaignStats._();

  const factory CampaignStats({
    @JsonKey(name: 'total_recipients', fromJson: asInt)
    @Default(0)
    int totalRecipients,
    @JsonKey(name: 'sent_count', fromJson: asInt) @Default(0) int sentCount,
    @JsonKey(name: 'delivered_count', fromJson: asInt)
    @Default(0)
    int deliveredCount,
    @JsonKey(name: 'read_count', fromJson: asInt) @Default(0) int readCount,
    @JsonKey(name: 'failed_count', fromJson: asInt) @Default(0) int failedCount,
    // Legacy fallbacks
    @JsonKey(fromJson: asInt) @Default(0) int total,
    @JsonKey(fromJson: asInt) @Default(0) int sent,
    @JsonKey(fromJson: asInt) @Default(0) int delivered,
    @JsonKey(fromJson: asInt) @Default(0) int read,
    @JsonKey(fromJson: asInt) @Default(0) int failed,
  }) = _CampaignStats;

  factory CampaignStats.fromJson(Map<String, dynamic> json) =>
      _$CampaignStatsFromJson(json);

  int get effectiveTotal => totalRecipients > 0 ? totalRecipients : total;
  int get effectiveSent => sentCount > 0 ? sentCount : sent;
  int get effectiveDelivered =>
      deliveredCount > 0 ? deliveredCount : delivered;
  int get effectiveRead => readCount > 0 ? readCount : read;
  int get effectiveFailed => failedCount > 0 ? failedCount : failed;
}

@freezed
abstract class Campaign with _$Campaign {
  const Campaign._();

  const factory Campaign({
    @JsonKey(fromJson: asInt) required int id,
    @Default('') String name,
    @Default('whatsapp') String channel,
    @Default('draft') String status,
    @JsonKey(name: 'template_id', fromJson: asIntOrNull) int? templateId,
    @JsonKey(name: 'template_name') String? templateName,
    @JsonKey(name: 'contact_list_id', fromJson: asIntOrNull) int? contactListId,
    @JsonKey(name: 'contact_list_name') String? contactListName,
    @JsonKey(name: 'channel_account_id', fromJson: asIntOrNull)
    int? channelAccountId,
    @JsonKey(name: 'total_recipients', fromJson: asInt)
    @Default(0)
    int totalRecipients,
    @JsonKey(name: 'sent_count', fromJson: asInt) @Default(0) int sentCount,
    @JsonKey(name: 'delivered_count', fromJson: asInt)
    @Default(0)
    int deliveredCount,
    @JsonKey(name: 'read_count', fromJson: asInt) @Default(0) int readCount,
    @JsonKey(name: 'failed_count', fromJson: asInt) @Default(0) int failedCount,
    @JsonKey(name: 'template_variables')
    @Default([])
    List<dynamic> templateVariables,
    @JsonKey(name: 'template_params', fromJson: _mapFromJson)
    @Default({})
    Map<String, dynamic> templateParams,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    @JsonKey(name: 'started_at') String? startedAt,
    @JsonKey(name: 'completed_at') String? completedAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'stats') CampaignStats? stats,
  }) = _Campaign;

  factory Campaign.fromJson(Map<String, dynamic> json) =>
      _$CampaignFromJson(json);

  bool get isDraft => status == 'draft';
  bool get isScheduled => status == 'scheduled';
  bool get isQueued => status == 'queued';
  bool get isSending => status == 'sending';
  bool get isCompleted => status == 'completed';
  bool get isPaused => status == 'paused';
  bool get isLive => isQueued || isSending;
  bool get canLaunch => isDraft || isScheduled || isPaused;
  bool get canCancel => isScheduled || isQueued || isSending;
  bool get canDelete => isDraft || isScheduled;

  int get effectiveTotal =>
      totalRecipients > 0 ? totalRecipients : (stats?.effectiveTotal ?? 0);
  int get effectiveSent =>
      sentCount > 0 ? sentCount : (stats?.effectiveSent ?? 0);
  int get effectiveDelivered =>
      deliveredCount > 0 ? deliveredCount : (stats?.effectiveDelivered ?? 0);
  int get effectiveFailed =>
      failedCount > 0 ? failedCount : (stats?.effectiveFailed ?? 0);

  int get processedCount => effectiveSent + effectiveFailed;

  double get progressPercent => effectiveTotal > 0
      ? (processedCount / effectiveTotal).clamp(0.0, 1.0)
      : 0.0;
}

@freezed
abstract class CampaignRecipient with _$CampaignRecipient {
  const CampaignRecipient._();

  const factory CampaignRecipient({
    @JsonKey(fromJson: asInt) required int id,
    @JsonKey(name: 'contact_id', fromJson: asIntOrNull) int? contactId,
    @JsonKey(name: 'contactName') String? contactName,
    @JsonKey(name: 'contact_name') String? legacyContactName,
    @JsonKey(name: 'contactPhone') String? contactPhone,
    String? phone,
    @JsonKey(name: 'contactEmail') String? contactEmail,
    @Default('pending') String status,
    @JsonKey(name: 'message_id') String? messageId,
    @JsonKey(name: 'error_message') String? errorMessage,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _CampaignRecipient;

  factory CampaignRecipient.fromJson(Map<String, dynamic> json) =>
      _$CampaignRecipientFromJson(json);

  String get displayName {
    final name = contactName ?? legacyContactName;
    if (name != null && name.trim().isNotEmpty) return name.trim();
    final target = displayTarget;
    if (target != 'N/A') return target;
    return 'Contact #${contactId ?? id}';
  }

  String get displayTarget {
    final p = contactPhone ?? phone;
    if (p != null && p.trim().isNotEmpty) return p.trim();
    if (contactEmail != null && contactEmail!.trim().isNotEmpty) {
      return contactEmail!.trim();
    }
    return 'N/A';
  }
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
