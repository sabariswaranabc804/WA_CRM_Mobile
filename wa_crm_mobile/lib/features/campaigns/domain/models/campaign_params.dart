import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_params.freezed.dart';
part 'campaign_params.g.dart';

@freezed
abstract class ListCampaignsParams with _$ListCampaignsParams {
  const factory ListCampaignsParams({
    String? channel,
    String? status,
    @Default(50) int limit,
    @Default(0) int offset,
  }) = _ListCampaignsParams;

  factory ListCampaignsParams.fromJson(Map<String, dynamic> json) =>
      _$ListCampaignsParamsFromJson(json);
}

@freezed
abstract class CreateCampaignParams with _$CreateCampaignParams {
  const CreateCampaignParams._();

  const factory CreateCampaignParams({
    required String name,
    @Default('whatsapp') String channel,
    @JsonKey(name: 'channel_account_id') required int channelAccountId,
    @JsonKey(name: 'template_id') required int templateId,
    @JsonKey(name: 'contact_list_id') int? contactListId,
    @JsonKey(name: 'recipient_phones')
    @Default(<String>[])
    List<String> recipientPhones,
    @JsonKey(name: 'template_variables')
    @Default([])
    List<String> templateVariables,
    @JsonKey(name: 'template_params')
    @Default({})
    Map<String, dynamic> templateParams,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
  }) = _CreateCampaignParams;

  factory CreateCampaignParams.fromJson(Map<String, dynamic> json) =>
      _$CreateCampaignParamsFromJson(json);

  Map<String, dynamic> toPayload() {
    return <String, dynamic>{
      'name': name.trim(),
      'channel': channel,
      'channel_account_id': channelAccountId,
      'template_id': templateId,
      'contact_list_id': ?contactListId,
      if (recipientPhones.isNotEmpty) 'recipient_phones': recipientPhones,
      'template_variables': templateVariables,
      'template_params': templateParams,
      'scheduled_at': ?scheduledAt,
    };
  }
}
