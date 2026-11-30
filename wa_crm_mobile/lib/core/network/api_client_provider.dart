import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/constants/app_navigator.dart';
import 'package:wa_crm_mobile/features/auth/presentation/screens/login_screen.dart';
import '../storage/token_storage_provider.dart';
import 'api_client.dart';
import 'dio_client.dart';

part 'api_client_provider.g.dart';

@riverpod
ApiClient apiClient(Ref ref) {
  final storage = ref.watch(tokenStorageProvider);
  final dioClient = DioClient(
    tokenStorage: storage,
    onSessionExpired: () async {
      await storage.clearTokens();
      appNavigatorKey.currentState?.pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(sessionExpired: true),
        ),
        (route) => false,
      );
    },
  );
  return ApiClient(dioClient.dio);
}
