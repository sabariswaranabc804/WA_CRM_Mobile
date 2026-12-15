import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/auth/permission_guard.dart';
import 'package:wa_crm_mobile/core/network/api_client.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/storage/token_storage.dart';
import 'package:wa_crm_mobile/core/storage/token_storage_provider.dart';
import 'package:wa_crm_mobile/features/auth/data/auth_repository.dart';
import 'package:wa_crm_mobile/features/auth/domain/models/auth_model.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller_state.dart';

class _FakeTokenStorage extends TokenStorage {
  @override
  Future<String?> getAccessToken() async => 'access';

  @override
  Future<String?> getRefreshToken() async => 'refresh';
}

class _FakeAuthRepository extends AuthRepository {
  AuthModel nextMe;
  _FakeAuthRepository(this.nextMe)
      : super(
          apiClient: ApiClient(Dio()),
          tokenStorage: _FakeTokenStorage(),
        );

  @override
  Future<AuthModel?> fetchCurrentSession() async => nextMe;
}

AuthModel _buildAuthModel({
  List<String> roles = const ['agent'],
  List<String> permissions = const [],
}) {
  return AuthModel.fromJson({
    'success': true,
    'message': 'ok',
    'data': {
      'user': {
        'id': '7',
        'tenant_id': '5',
        'name': 'Test User',
        'email': 'test@example.com',
        'status': 'active',
        'auth_provider': 'local',
        'last_login_at': '2026-12-08T07:43:04.404Z',
        'created_at': '2026-08-22T17:04:12.136Z',
        'updated_at': '2026-08-22T17:04:12.136Z',
        'roles': roles,
        'role_ids': const [2],
        'permissions': permissions,
        'role_permissions': const <String>[],
      },
      'tenant': {
        'id': '5',
        'name': 'Akilam-Technology',
        'slug': 'akilam-technology',
        'status': 'trial',
        'timezone': 'Asia/Kolkata',
        'created_at': '2026-08-22T17:04:11.893Z',
        'updated_at': '2026-08-22T17:04:11.893Z',
      },
      'accessToken': 'access',
      'refreshToken': 'refresh',
      'sessionId': 1,
    },
  });
}

void main() {
  testWidgets(
      'PermissionGate hides/shows reactively when refreshPermissions updates permissions',
      (tester) async {
    final initialAuth = _buildAuthModel(
      roles: const ['agent'],
      permissions: const ['inbox.view'],
    );
    final updatedAuth = _buildAuthModel(
      roles: const ['agent'],
      permissions: const ['inbox.view', 'contact.create'],
    );
    final fakeRepo = _FakeAuthRepository(updatedAuth);

    late ProviderContainer container;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          tokenStorageProvider.overrideWithValue(_FakeTokenStorage()),
          apiClientProvider.overrideWithValue(ApiClient(Dio())),
          authRepositoryProvider.overrideWithValue(fakeRepo),
        ],
        child: Consumer(
          builder: (context, ref, _) {
            container = ProviderScope.containerOf(context);
            return const MaterialApp(
              home: Scaffold(
                body: Column(
                  children: [
                    PermissionGate(
                      permission: 'inbox.view',
                      child: Text('Inbox Allowed'),
                    ),
                    PermissionGate(
                      permission: 'contact.create',
                      child: Text('Create Contact Allowed'),
                    ),
                    PermissionGate(
                      permission: 'campaign.view',
                      fallback: NoAccessView(moduleName: 'Campaigns'),
                      child: Text('Campaigns Allowed'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );

    // Set initial authenticated state
    container.read(authControllerProvider.notifier).state = AuthControllerState(
      isLoading: false,
      authModel: initialAuth,
    );
    await tester.pump();

    expect(find.text('Inbox Allowed'), findsOneWidget);
    expect(find.text('Create Contact Allowed'), findsNothing);
    expect(
      find.text('Contact your admin for access to Campaigns.'),
      findsOneWidget,
    );

    // Admin grants 'contact.create' -> refreshPermissions() picks it up live
    await container.read(authControllerProvider.notifier).refreshPermissions();
    await tester.pump();

    expect(find.text('Inbox Allowed'), findsOneWidget);
    expect(find.text('Create Contact Allowed'), findsOneWidget);

    // Admin revokes 'inbox.view' -> refreshPermissions() hides it live
    fakeRepo.nextMe = _buildAuthModel(
      roles: const ['agent'],
      permissions: const ['contact.create'],
    );
    await container.read(authControllerProvider.notifier).refreshPermissions();
    await tester.pump();

    expect(find.text('Inbox Allowed'), findsNothing);
    expect(find.text('Create Contact Allowed'), findsOneWidget);
  });
}
