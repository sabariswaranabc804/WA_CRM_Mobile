import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/app_navigator.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller.dart';
import 'package:wa_crm_mobile/features/auth/presentation/screens/login_screen.dart';
import '../storage/token_storage_provider.dart';
import 'api_client.dart';
import 'dio_client.dart';

part 'api_client_provider.g.dart';

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) {
  final storage = ref.watch(tokenStorageProvider);
  var isRedirecting = false;

  final dioClient = DioClient(
    tokenStorage: storage,
    onSessionExpired: () async {
      if (ref.mounted) {
        ref.read(realtimeServiceProvider).disconnect();
      }
      await storage.clearTokens();

      if (!isRedirecting) {
        isRedirecting = true;
        try {
          appNavigatorKey.currentState?.pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) => const LoginScreen(sessionExpired: true),
            ),
            (route) => false,
          );
          if (ref.mounted) {
            ref
                .read(authControllerProvider.notifier)
                .clearSessionStateOnly();
          }
        } finally {
          Future.microtask(() => isRedirecting = false);
        }
      }
    },
  );
  return ApiClient(dioClient.dio, authInterceptor: dioClient.authInterceptor);
}
