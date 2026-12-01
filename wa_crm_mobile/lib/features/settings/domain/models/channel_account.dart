import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'channel_account.freezed.dart';
part 'channel_account.g.dart';

@freezed
abstract class ChannelAccount with _$ChannelAccount {
  const ChannelAccount._();

  const factory ChannelAccount({
    @JsonKey(fromJson: asInt) required int id,
    @Default('') String name,
    String? label,
    @JsonKey(name: 'phone_number') @Default('') String phoneNumber,
    @JsonKey(name: 'display_phone_number') String? displayPhoneNumber,
    @Default('whatsapp') String channel,
    @Default('connected') String status,
    @JsonKey(name: 'quality_rating') String? qualityRating,
    @JsonKey(name: 'verified_name') String? verifiedName,
  }) = _ChannelAccount;

  factory ChannelAccount.fromJson(Map<String, dynamic> json) =>
      _$ChannelAccountFromJson(json);

  String get displayLabel =>
      (label != null && label!.trim().isNotEmpty)
          ? label!.trim()
          : (verifiedName?.isNotEmpty == true ? verifiedName! : name);

  String get displayPhone =>
      (displayPhoneNumber != null && displayPhoneNumber!.trim().isNotEmpty)
          ? displayPhoneNumber!.trim()
          : phoneNumber;

  bool get isConnected => status.toLowerCase() == 'connected';
}
