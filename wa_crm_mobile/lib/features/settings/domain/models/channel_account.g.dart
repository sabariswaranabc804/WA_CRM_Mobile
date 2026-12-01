// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChannelAccount _$ChannelAccountFromJson(Map<String, dynamic> json) =>
    _ChannelAccount(
      id: asInt(json['id']),
      name: json['name'] as String? ?? '',
      label: json['label'] as String?,
      phoneNumber: json['phone_number'] as String? ?? '',
      displayPhoneNumber: json['display_phone_number'] as String?,
      channel: json['channel'] as String? ?? 'whatsapp',
      status: json['status'] as String? ?? 'connected',
      qualityRating: json['quality_rating'] as String?,
      verifiedName: json['verified_name'] as String?,
    );

Map<String, dynamic> _$ChannelAccountToJson(_ChannelAccount instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'label': instance.label,
      'phone_number': instance.phoneNumber,
      'display_phone_number': instance.displayPhoneNumber,
      'channel': instance.channel,
      'status': instance.status,
      'quality_rating': instance.qualityRating,
      'verified_name': instance.verifiedName,
    };
