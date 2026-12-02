import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/storage/token_storage.dart';
import 'package:wa_crm_mobile/core/storage/token_storage_provider.dart';
import 'package:wa_crm_mobile/core/theme/theme_controller.dart';
import 'package:wa_crm_mobile/features/settings/data/settings_repository.dart';

class _FakeApiClient extends ApiClient {
  final Map<String, dynamic> Function(String url) onGet;

  _FakeApiClient(this.onGet) : super(Dio());

  @override
  Future<dynamic> getApiConnection({
    required String url,
    dynamic queryParameters,
    bool requiresAuth = true,
  }) async {
    return onGet(url);
  }
}

class _InMemoryTokenStorage extends TokenStorage {
  String? _theme;

  @override
  Future<void> saveThemeMode(String mode) async => _theme = mode;

  @override
  Future<String?> getThemeMode() async => _theme;
}

void main() {
  group('SettingsRepository.getWorkspaceProfile', () {
    test('parses live /auth/me nested { user, tenant } payload', () async {
      final repo = SettingsRepository(
        apiClient: _FakeApiClient((url) {
          return {
            'success': true,
            'data': {
              'user': {
                'id': '7',
                'tenant_id': '5',
                'name': 'Social Team',
                'email': 'info@akilamtechnology.com',
                'status': 'active',
                'auth_provider': 'local',
                'created_at': '2026-01-01T00:00:00Z',
                'updated_at': '2026-01-01T00:00:00Z',
                'roles': ['admin'],
              },
              'tenant': {
                'id': '5',
                'name': 'Akilam-Technology',
                'slug': 'akilam-technology',
                'status': 'trial',
                'timezone': 'Asia/Kolkata',
                'created_at': '2026-01-01T00:00:00Z',
                'updated_at': '2026-01-01T00:00:00Z',
              },
            },
          };
        }),
      );

      final profile = await repo.getWorkspaceProfile();
      expect(profile.user.name, 'Social Team');
      expect(profile.user.email, 'info@akilamtechnology.com');
      expect(profile.user.roles, ['admin']);
      expect(profile.tenant, isNotNull);
      expect(profile.tenant!.name, 'Akilam-Technology');
      expect(profile.tenant!.slug, 'akilam-technology');
      expect(profile.tenant!.timezone, 'Asia/Kolkata');
    });
  });

  group('ThemeController', () {
    test('switches and persists ThemeMode via TokenStorage', () async {
      final storage = _InMemoryTokenStorage();
      final container = ProviderContainer(
        overrides: [
          tokenStorageProvider.overrideWithValue(storage),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(themeControllerProvider), ThemeMode.system);

      await container
          .read(themeControllerProvider.notifier)
          .setThemeMode(ThemeMode.dark);

      expect(container.read(themeControllerProvider), ThemeMode.dark);
      expect(await storage.getThemeMode(), 'dark');
    });
  });
}
