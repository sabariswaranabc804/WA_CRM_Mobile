
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../storage/token_storage.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;
  final Dio refreshDio;
  final TokenStorage tokenStorage;
  final String refreshUrl;
  final Future<void> Function()? onSessionExpired;

  Future<String>? _refreshFuture;
  Future<void>? _expiringFuture;
  int _sessionEpoch = 0;
  bool _signedOut = false;

  AuthInterceptor({
    required this.dio,
    required this.refreshDio,
    required this.tokenStorage,
    required this.refreshUrl,
    this.onSessionExpired,
  });

  /// Marks the client as intentionally signed out so late/in-flight 401s never
  /// trigger token refresh or duplicate session-expired redirects to Login.
  void markSignedOut() {
    _signedOut = true;
    _sessionEpoch++;
    _refreshFuture = null;
  }

  /// Resets in-flight refresh state and advances the session epoch so stale
  /// refreshes cannot write tokens after logout or session expiry.
  void resetSession() {
    _signedOut = false;
    _sessionEpoch++;
    _refreshFuture = null;
  }

  /// Refreshes and persists a fresh access token using the stored refresh token.
  /// Safe to call directly (e.g. when SSE receives HTTP 401).
  Future<String> refreshAccessToken() => _refreshAccessToken();

  // 1. Automatically attach Access Token
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final requiresAuth = options.extra['requiresAuth'] != false;
      if (kDebugMode) {
        final access = await tokenStorage.getAccessToken();
        final refresh = await tokenStorage.getRefreshToken();
        debugPrint('🔑 [${options.path}] Access: $access');
        debugPrint('🔄 [${options.path}] Refresh: $refresh');
      }

      if (requiresAuth) {
        final inFlight = _refreshFuture;
        if (inFlight != null) {
          try {
            await inFlight;
          } catch (_) {}
        }

        final token = await tokenStorage.getAccessToken();

        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      }

      handler.next(options);
    } catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: e,
        ),
      );
    }
  }

  // 2. Handle expired Access Token
  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final request = err.requestOptions;

    final requiresAuth = request.extra['requiresAuth'] != false;

    final alreadyRetried = request.extra['retried'] == true;

    if (err.response?.statusCode != 401 ||
        !requiresAuth ||
        alreadyRetried ||
        _signedOut) {
      return handler.next(err);
    }

    final authHeader = request.headers['Authorization']?.toString() ?? '';
    final failedToken = authHeader.startsWith('Bearer ')
        ? authHeader.substring(7).trim()
        : null;

    try {
      final newToken = await _refreshAccessToken(failedToken: failedToken);

      request.headers['Authorization'] = 'Bearer $newToken';
      request.extra['retried'] = true;

      final response = await dio.fetch(request);

      return handler.resolve(response);
    } on DioException catch (e) {
      return handler.next(e);
    } catch (_) {
      return handler.next(err);
    }
  }

  // 3. Single refresh request for concurrent 401 errors
  Future<String> _refreshAccessToken({String? failedToken}) {
    final existing = _refreshFuture;

    if (existing != null) {
      return existing;
    }

    final future = _performRefresh(failedToken: failedToken);

    _refreshFuture = future;

    return future.whenComplete(() {
      if (identical(_refreshFuture, future)) {
        _refreshFuture = null;
      }
    });
  }

  // 4. Call Refresh API
  Future<String> _performRefresh({String? failedToken}) async {
    if (_signedOut) {
      throw StateError('Session is signed out');
    }
    final epoch = _sessionEpoch;

    // If another request already rotated accessToken in storage before this
    // 401 entered _performRefresh, reuse it without burning the rotated refreshToken.
    final latestAccess = await tokenStorage.getAccessToken();
    if (latestAccess != null &&
        latestAccess.isNotEmpty &&
        failedToken != null &&
        failedToken.isNotEmpty &&
        latestAccess != failedToken) {
      return latestAccess;
    }

    final refreshToken = await tokenStorage.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      if (!_signedOut) {
        await _expireSession();
      }
      throw Exception('Refresh token unavailable');
    }

    try {
      final response = await refreshDio.post(
        refreshUrl,
        data: {
          'refreshToken': refreshToken,
        },
      );

      final dynamic raw = response.data;
      final Map<String, dynamic> data = raw is Map<String, dynamic>
          ? raw
          : (raw is Map ? Map<String, dynamic>.from(raw) : <String, dynamic>{});

      // Defensive unwrapping: support both wrapped { "data": { ... } } and flat { ... }
      final Map<dynamic, dynamic> payload =
          (data['data'] is Map) ? data['data'] as Map : data;

      final newAccessToken = payload['accessToken']?.toString() ??
          payload['access_token']?.toString() ??
          payload['token']?.toString() ??
          '';

      final newRefreshToken = payload['refreshToken']?.toString() ??
          payload['refresh_token']?.toString() ??
          refreshToken;

      if (newAccessToken.isEmpty) {
        throw const FormatException(
          'Empty access token returned by refresh endpoint',
        );
      }

      if (epoch != _sessionEpoch) {
        throw StateError('Session reset during token refresh');
      }

      // Save both tokens, including rotated refresh token.
      await tokenStorage.saveTokens(
        accessToken: newAccessToken,
        refreshToken: newRefreshToken,
      );

      return newAccessToken;
    } on DioException catch (e) {
      // Logout only when refresh token is permanently rejected (400, 401, 403).
      final statusCode = e.response?.statusCode;
      if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
        await _expireSession();
      }
      rethrow;
    } on FormatException {
      await _expireSession();
      rethrow;
    } catch (_) {
      rethrow;
    }
  }

  Future<void> _expireSession() {
    if (_signedOut) return Future.value();
    final active = _expiringFuture;
    if (active != null) return active;

    _signedOut = true;
    _sessionEpoch++;
    final future = () async {
      await tokenStorage.clearTokens();
      await onSessionExpired?.call();
    }().whenComplete(() {
      _expiringFuture = null;
    });

    _expiringFuture = future;
    return future;
  }
}
