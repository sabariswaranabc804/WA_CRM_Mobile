import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'channel_account.freezed.dart';
part 'channel_account.g.dart';

@freezed
abstract class ChannelAccount with _$ChannelAccount {
  const factory ChannelAccount({
    @JsonKey(fromJson: asInt) required int id,
    required String name,
    @JsonKey(name: 'phone_number') required String phoneNumber,
    @Default('whatsapp') String channel,
    @Default('connected') String status, // 'connected', 'disconnected', 'pending'
    @JsonKey(name: 'quality_rating') String? qualityRating,
    @JsonKey(name: 'verified_name') String? verifiedName,
  }) = _ChannelAccount;

  factory ChannelAccount.fromJson(Map<String, dynamic> json) =>
      _$ChannelAccountFromJson(json);
}
