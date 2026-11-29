import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wa_crm_mobile/core/utils/json_utils.dart';

part 'app_notification.freezed.dart';
part 'app_notification.g.dart';

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    @JsonKey(fromJson: asInt) required int id,
    required String title,
    required String message,
    @Default('info') String type,
    @JsonKey(name: 'is_read', fromJson: asBool) @Default(false) bool isRead,
    @JsonKey(name: 'created_at') String? createdAt,
    dynamic data,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}
