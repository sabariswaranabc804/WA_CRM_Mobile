import 'package:freezed_annotation/freezed_annotation.dart';

part 'campaign_params.freezed.dart';
part 'campaign_params.g.dart';

@freezed
abstract class ListCampaignsParams with _$ListCampaignsParams {
  const factory ListCampaignsParams({
    String? status,
    @Default(1) int page,
    @Default(20) int limit,
  }) = _ListCampaignsParams;

  factory ListCampaignsParams.fromJson(Map<String, dynamic> json) =>
      _$ListCampaignsParamsFromJson(json);
}

@freezed
abstract class CreateCampaignParams with _$CreateCampaignParams {
  const factory CreateCampaignParams({
    required String name,
    @JsonKey(name: 'template_id') required int templateId,
    @JsonKey(name: 'contact_list_id') required int contactListId,
    @JsonKey(name: 'channel_account_id') int? channelAccountId,
    @JsonKey(name: 'scheduled_at') String? scheduledAt,
    @JsonKey(name: 'variable_mappings') @Default({}) Map<String, String> variableMappings,
  }) = _CreateCampaignParams;

  factory CreateCampaignParams.fromJson(Map<String, dynamic> json) =>
      _$CreateCampaignParamsFromJson(json);
}
