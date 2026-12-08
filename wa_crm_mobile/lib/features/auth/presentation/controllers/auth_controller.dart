import 'dart:developer' as developer;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:wa_crm_mobile/core/network/api_client_provider.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';
import 'package:wa_crm_mobile/core/network/realtime_service.dart';
import 'package:wa_crm_mobile/core/storage/token_storage_provider.dart';
import 'package:wa_crm_mobile/features/auth/data/auth_repository.dart';
import 'package:wa_crm_mobile/features/auth/domain/models/login_params.dart';
import 'package:wa_crm_mobile/features/auth/presentation/controllers/auth_controller_state.dart';
import 'package:wa_crm_mobile/features/chat/presentation/controllers/chat_thread_controller.dart';
import 'package:wa_crm_mobile/features/home/presentation/screens/home_shell.dart';

part 'auth_controller.g.dart';

enum SessionRestoreStatus {
  authenticated,
  unauthenticated,
  expired,
  offlineWithToken,
}

@Riverpod(keepAlive: true)
class AuthController extends _$AuthController {
  @override
  AuthControllerState build() {
    return AuthControllerState.initial();
  }

  AuthRepository get _authRepository => ref.read(authRepositoryProvider);

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }

  Future<SessionRestoreStatus> restoreSession() async {
    final storage = ref.read(tokenStorageProvider);
    final access = await storage.getAccessToken();
    final refresh = await storage.getRefreshToken();

    if ((access == null || access.isEmpty) &&
        (refresh == null || refresh.isEmpty)) {
      return SessionRestoreStatus.unauthenticated;
    }

    ref.read(apiClientProvider).resetAuthSession();
    try {
      final session = await _authRepository.fetchCurrentSession();
      if (!ref.mounted) return SessionRestoreStatus.unauthenticated;
      if (session != null) {
        state = state.copyWith(authModel: session, errorMessage: null);
        return SessionRestoreStatus.authenticated;
      }
      await storage.clearTokens();
      return SessionRestoreStatus.expired;
    } on ApiException catch (e) {
      if (e.statusCode == 400 || e.statusCode == 401 || e.statusCode == 403) {
        await storage.clearTokens();
        if (ref.mounted) {
          state = AuthControllerState.initial();
        }
        return SessionRestoreStatus.expired;
      }
      return SessionRestoreStatus.offlineWithToken;
    } catch (_) {
      return SessionRestoreStatus.offlineWithToken;
    }
  }

  Future<bool> signIn(LoginParams params) async {
    if (state.isLoading) return false;

    state = state.copyWith(
      isLoading: true,
      errorMessage: null,
    );

    try {
      final session = await _authRepository.login(params: params);
      if (!ref.mounted) return false;

      state = state.copyWith(
        authModel: session,
        isLoading: false,
        errorMessage: null,
      );

      ref.read(realtimeServiceProvider).start();
      return true;
    } on ApiException catch (e) {
      if (!ref.mounted) return false;
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.message,
      );
      return false;
    } catch (e, st) {
      developer.log(
        'Unexpected sign-in failure: $e',
        name: 'AUTH_CONTROLLER',
        error: e,
        stackTrace: st,
      );
      if (!ref.mounted) return false;
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Something went wrong. Please try again.',
      );
      return false;
    }
  }

  Future<void> signOut() async {
    ref.read(realtimeServiceProvider).disconnect();
    await _authRepository.logout();
    clearSessionStateOnly();
  }

  /// Silently refreshes `/auth/me` to sync live permission/role changes
  /// made by an admin without disrupting active screens.
  Future<void> refreshPermissions() async {
    if (state.authModel == null) return;
    try {
      final me = await ref.read(authRepositoryProvider).fetchCurrentSession();
      if (!ref.mounted || state.authModel == null || me == null) return;
      state = state.copyWith(authModel: me);
    } catch (_) {
      // 401 is handled by AuthInterceptor; ignore transient network errors.
    }
  }

  /// Clears auth state and resets navigation/selection helpers cleanly without
  /// invalidating still-mounted autoDispose feature controllers (which would
  /// otherwise rebuild during the route transition and fire unauthenticated
  /// 401 requests that re-trigger onSessionExpired -> LoginScreen loops).
  void clearSessionStateOnly() {
    if (!ref.mounted) return;
    state = AuthControllerState.initial();
    for (final reset in <void Function()>[
      () => ref.read(homeTabIndexProvider.notifier).selectTab(0),
      () => ref.read(activeConversationIdProvider.notifier).setActive(null),
    ]) {
      try {
        reset();
      } catch (_) {}
    }
  }
}
