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

class WorkspaceProfile {
  final AuthModelDataUser user;
  final AuthModelDataTenant? tenant;

  const WorkspaceProfile({required this.user, this.tenant});
}

@riverpod
SettingsRepository settingsRepository(Ref ref) {
  final client = ref.watch(apiClientProvider);
  return SettingsRepository(apiClient: client);
}

class SettingsRepository {
  final ApiClient apiClient;

  SettingsRepository({required this.apiClient});

  /// Fetches live GET /api/v1/auth/me returning both `user` and `tenant`
  /// (with fallback support if `data` is a flat user object).
  Future<WorkspaceProfile> getWorkspaceProfile() async {
    final response = await apiClient.getApiConnection(url: ApiEndpoints.me);
    final resMap = _toMap(response);
    final data = resMap['data'] is Map ? _toMap(resMap['data']) : resMap;

    if (data['user'] is Map) {
      final user = AuthModelDataUser.fromJson(_toMap(data['user']));
      final tenant = data['tenant'] is Map
          ? AuthModelDataTenant.fromJson(_toMap(data['tenant']))
          : null;
      return WorkspaceProfile(user: user, tenant: tenant);
    }

    return WorkspaceProfile(
      user: AuthModelDataUser.fromJson(data),
      tenant: null,
    );
  }

  Future<AuthModelDataUser> getMe() async {
    final profile = await getWorkspaceProfile();
    return profile.user;
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.changePassword,
      params: {
        'currentPassword': oldPassword,
        'old_password': oldPassword,
        'newPassword': newPassword,
        'new_password': newPassword,
      },
    );
  }

  Future<void> deleteAccount({
    required String confirmSlug,
    String? password,
  }) async {
    await apiClient.postApiConnection(
      url: ApiEndpoints.deleteAccount,
      params: {
        'confirmSlug': confirmSlug.trim(),
        if (password != null && password.isNotEmpty) 'password': password,
      },
    );
  }

  Future<List<AppNotification>> getNotifications() async {
    try {
      final response = await apiClient.getApiConnection(
        url: ApiEndpoints.notifications,
      );
      final resMap = _toMap(response);
      final rawList = resMap['data'] is List
          ? resMap['data'] as List
          : (response is List ? response : const []);

      final items = <AppNotification>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(AppNotification.fromJson(_toMap(item)));
          } catch (e, st) {
            developer.log(
              'Failed to parse notification: $e',
              error: e,
              stackTrace: st,
              name: 'SETTINGS_REPO',
            );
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
      final rawList = resMap['data'] is List
          ? resMap['data'] as List
          : (response is List ? response : const []);

      final items = <ChannelAccount>[];
      for (final item in rawList) {
        if (item is Map) {
          try {
            items.add(ChannelAccount.fromJson(_toMap(item)));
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
        final decoded = jsonDecode(response);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return <String, dynamic>{};
  }
}
