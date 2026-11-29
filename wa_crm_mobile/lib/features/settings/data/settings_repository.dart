import 'dart:convert';
import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/api_endpoints.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/features/auth/domain/models/auth_model.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/app_notification.dart';
import 'package:wa_crm_mobile/features/settings/domain/models/channel_account.dart';

part 'settings_repository.g.dart';

@riverpod
SettingsRepository settingsRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return SettingsRepository(apiClient: client);
}

class SettingsRepository {
  final ApiClient apiClient;

  SettingsRepository({required this.apiClient});

  Future<AuthModelDataUser> getMe() async {
    final response = await apiClient.getApiConnection(
      url: ApiEndpoints.me,
    );
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? resMap['data'] as Map<String, dynamic> : resMap;
    return AuthModelDataUser.fromJson(data);
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.changePassword,
      params: {
        'old_password': oldPassword,
        'new_password': newPassword,
      },
    );
  }

  Future<List<AppNotification>> getNotifications() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.notifications,
      );
      final resMap = _toMap(response);
      final rawList = resMap['data'] is List ? resMap['data'] as List : (response is List ? response : []);

      final items = <AppNotification>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(AppNotification.fromJson(Map<String, dynamic>.from(item)));
          } catch (e, st) {
            developer.log('Failed to parse notification: $e', error: e, stackTrace: st, name: 'SETTINGS_REPO');
          }
        }
      }
      return items;
    } catch (_) {
      return [];
    }
  }

  Future<void> markAllNotificationsRead() async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.notificationsReadAll,
      params: const {},
    );
  }

  Future<void> markNotificationRead(int id) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.notificationRead(id),
      params: const {},
    );
  }

  Future<List<ChannelAccount>> getChannelAccounts() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.channelAccounts,
      );
      final resMap = _toMap(response);
      final rawList = resMap['data'] is List ? resMap['data'] as List : (response is List ? response : []);

      final items = <ChannelAccount>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(ChannelAccount.fromJson(Map<String, dynamic>.from(item)));
          } catch (_) {}
        }
      }
      return items;
    } catch (_) {
      return [];
    }
  }

  Map<String, dynamic> _toMap(dynamic response) {
    if (response is Map<String, dynamic>) return response;
    if (response is Map) return Map<String, dynamic>.from(response);
    if (response is String && response.trim().startsWith('{')) {
      try {
        return jsonDecode(response) as Map<String, dynamic>;
      } catch (_) {}
    }
    return <String, dynamic>{};
  }
}
