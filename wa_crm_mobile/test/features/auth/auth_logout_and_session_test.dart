import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/constants/app_navigator.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/core/storage/token_storage.dart';
import 'package:wa_crm_mobile/core/storage/token_storage_provider.dart';
import 'package:wa_crm_mobile/core/theme/theme_controller.dart';
import 'package:wa_crm_mobile/features/auth/data/auth_repository.dart';
import 'package:wa_crm_mobile/features/auth/domain/models/auth_model.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/auth/presentation/screens/login_screen.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/campaigns_controller.dart';
import 'package:wa_crm_mobile/features/campaigns/presentation/controllers/state/campaigns_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_controller.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/state/chat_controller_state.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/contacts_controller.dart';
import 'package:wa_crm_mobile/features/contacts/presentation/controllers/state/contacts_controller_state.dart';
import 'package:wa_crm_mobile/features/segments/presentation/controllers/segments_controller.dart';
import 'package:wa_crm_mobile/features/settings/presentation/controllers/settings_controller.dart';
import 'package:wa_crm_mobile/features/settings/presentation/screens/settings_screen.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/templates_controller.dart';
import 'package:wa_crm_mobile/features/templates/presentation/controllers/state/templates_controller_state.dart';

class _InMemoryTokenStorage extends TokenStorage {
  String? access = 'valid_access';
  String? refresh = 'valid_refresh';
  String? slug = 'acme';
  String? email = 'agent@acme.com';
  bool clearCalled = false;

  @override
  Future<String?> getAccessToken() async => access;

  @override
  Future<String?> getRefreshToken() async => refresh;

  @override
  Future<String?> getTenantSlug() async => slug;

  @override
  Future<String?> getLastEmail() async => email;

  @override
  Future<String?> getThemeMode() async => 'system';

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    access = accessToken;
    refresh = refreshToken;
  }

  @override
  Future<void> clearTokens() async {
    clearCalled = true;
    access = null;
    refresh = null;
  }
}

class _SpyRealtimeService extends RealtimeService {
  bool disconnected = false;
  _SpyRealtimeService(super.ref);

  @override
  void start() {}

  @override
  void ensureConnected() {}

  @override
  void disconnect() {
    disconnected = true;
    super.disconnect();
  }
}

class _FakeAuthRepository extends AuthRepository {
  final _InMemoryTokenStorage memStorage;
  bool logoutCalled = false;
  bool rejectSession = false;

  _FakeAuthRepository(this.memStorage)
      : super(
          apiClient: ApiClient(Dio()),
          tokenStorage: memStorage,
        );

  @override
  Future<AuthModel?> fetchCurrentSession() async {
    if (rejectSession) {
      throw ApiException('Invalid refresh token', statusCode: 401);
    }
    return const AuthModel(
      success: true,
      message: 'ok',
      data: AuthModelData(
        user: AuthModelDataUser(
          id: '7',
          tenantId: '5',
          name: 'Admin User',
          email: 'agent@acme.com',
          status: 'active',
          authProvider: 'local',
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-01T00:00:00Z',
        ),
        tenant: AuthModelDataTenant(
          id: '5',
          name: 'Acme',
          slug: 'acme',
          status: 'active',
          timezone: 'Asia/Kolkata',
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-01T00:00:00Z',
        ),
        accessToken: 'valid_access',
        refreshToken: 'valid_refresh',
        sessionId: 1,
      ),
    );
  }

  @override
  Future<void> logout() async {
    logoutCalled = true;
    await memStorage.clearTokens();
  }
}

class _StubThemeController extends ThemeController {
  @override
  ThemeMode build() => ThemeMode.light;
}

class _StubSettingsNotifier extends SettingsNotifier {
  @override
  SettingsState build() => const SettingsState(
        user: AuthModelDataUser(
          id: '7',
          tenantId: '5',
          name: 'Admin User',
          email: 'agent@acme.com',
          status: 'active',
          authProvider: 'local',
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-01T00:00:00Z',
        ),
        tenant: AuthModelDataTenant(
          id: '5',
          name: 'Acme',
          slug: 'acme',
          status: 'active',
          timezone: 'Asia/Kolkata',
          createdAt: '2026-01-01T00:00:00Z',
          updatedAt: '2026-01-01T00:00:00Z',
        ),
        isLoading: false,
      );
}

class _StubChatController extends ChatController {
  @override
  ChatControllerState build() => const ChatControllerState(isLoading: false);
}

class _StubContactsController extends ContactsController {
  @override
  ContactsControllerState build() => const ContactsControllerState();
}

class _StubSegmentsNotifier extends SegmentsNotifier {
  @override
  SegmentsState build() => const SegmentsState(isLoading: false);
}

class _StubCampaignsController extends CampaignsController {
  @override
  CampaignsControllerState build() => const CampaignsControllerState();
}

class _StubTemplatesController extends TemplatesController {
  @override
  TemplatesControllerState build() => const TemplatesControllerState();
}

void main() {
  group('AuthController session restore', () {
    test('returns authenticated and populates user on valid session', () async {
      final storage = _InMemoryTokenStorage();
      final repo = _FakeAuthRepository(storage);
      final container = ProviderContainer(
        overrides: [
          tokenStorageProvider.overrideWithValue(storage),
          authRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      final status = await container
          .read(authControllerProvider.notifier)
          .restoreSession();

      expect(status, SessionRestoreStatus.authenticated);
      expect(
        container.read(authControllerProvider).authModel?.data.user.email,
        'agent@acme.com',
      );
    });

    test('returns expired and clears tokens when /auth/me fails 401', () async {
      final storage = _InMemoryTokenStorage();
      final repo = _FakeAuthRepository(storage)..rejectSession = true;
      final container = ProviderContainer(
        overrides: [
          tokenStorageProvider.overrideWithValue(storage),
          authRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      final status = await container
          .read(authControllerProvider.notifier)
          .restoreSession();

      expect(status, SessionRestoreStatus.expired);
      expect(storage.clearCalled, isTrue);
      expect(storage.access, isNull);
    });
  });

  testWidgets('SettingsScreen Sign Out clears tokens, disconnects SSE, and navigates to LoginScreen',
      (tester) async {
    final storage = _InMemoryTokenStorage();
    final repo = _FakeAuthRepository(storage);
    late _SpyRealtimeService spyRealtime;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tokenStorageProvider.overrideWithValue(storage),
          authRepositoryProvider.overrideWithValue(repo),
          themeControllerProvider.overrideWith(_StubThemeController.new),
          settingsControllerProvider.overrideWith(_StubSettingsNotifier.new),
          chatControllerProvider.overrideWith(_StubChatController.new),
          contactsControllerProvider.overrideWith(_StubContactsController.new),
          segmentsControllerProvider.overrideWith(_StubSegmentsNotifier.new),
          campaignsControllerProvider.overrideWith(_StubCampaignsController.new),
          templatesControllerProvider.overrideWith(_StubTemplatesController.new),
          realtimeServiceProvider.overrideWith((ref) {
            spyRealtime = _SpyRealtimeService(ref);
            return spyRealtime;
          }),
        ],
        child: MaterialApp(
          navigatorKey: appNavigatorKey,
          home: const SettingsScreen(),
        ),
      ),
    );

    final signOutButton = find.text('Sign Out');
    await tester.scrollUntilVisible(signOutButton, 250);
    await tester.tap(signOutButton);
    await tester.pumpAndSettle();

    expect(find.text('Sign Out of Bulk Chat?'), findsOneWidget);

    // Tap the confirm 'Sign Out' button inside the AlertDialog
    await tester.tap(find.text('Sign Out').last);
    await tester.pumpAndSettle();

    expect(repo.logoutCalled, isTrue);
    expect(storage.clearCalled, isTrue);
    expect(spyRealtime.disconnected, isTrue);
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(SettingsScreen), findsNothing);
  });
}
