import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/network/auth_interceptor.dart';
import 'package:wa_crm_mobile/core/storage/token_storage.dart';

class MockTokenStorage extends TokenStorage {
  String? access;
  String? refresh;

  MockTokenStorage({this.access = 'old_access', this.refresh = 'valid_refresh'});

  @override
  Future<String?> getAccessToken() async => access;

  @override
  Future<String?> getRefreshToken() async => refresh;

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
    access = null;
    refresh = null;
  }
}

class MockHttpAdapter implements HttpClientAdapter {
  final Future<ResponseBody> Function(RequestOptions options) handler;

  MockHttpAdapter(this.handler);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    return handler(options);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('AuthInterceptor - Enterprise 2-Token Architecture', () {
    test('Automatically attaches Bearer access token on request', () async {
      final storage = MockTokenStorage(access: 'token_123');
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          refreshDio: refreshDio,
          tokenStorage: storage,
          refreshUrl: '/auth/refresh',
        ),
      );

      String? capturedAuthHeader;
      dio.httpClientAdapter = MockHttpAdapter((options) async {
        capturedAuthHeader = options.headers['Authorization'];
        return ResponseBody.fromString(
          jsonEncode({'success': true}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      final response = await dio.get('/test');
      expect(response.statusCode, equals(200));
      expect(capturedAuthHeader, equals('Bearer token_123'));
    });

    test('On 401: seamlessly refreshes token, updates storage, and retries original request', () async {
      final storage = MockTokenStorage(access: 'expired_access', refresh: 'valid_refresh');
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          refreshDio: refreshDio,
          tokenStorage: storage,
          refreshUrl: '/auth/refresh',
        ),
      );

      int requestAttempts = 0;
      dio.httpClientAdapter = MockHttpAdapter((options) async {
        requestAttempts++;
        if (options.headers['Authorization'] == 'Bearer expired_access') {
          return ResponseBody.fromString(
            jsonEncode({'error': 'Unauthorized'}),
            401,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        }

        // Successfully retried with new token!
        return ResponseBody.fromString(
          jsonEncode({'data': 'success_after_refresh'}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      refreshDio.httpClientAdapter = MockHttpAdapter((options) async {
        return ResponseBody.fromString(
          jsonEncode({
            'success': true,
            'data': {
              'accessToken': 'new_rotated_access',
              'refreshToken': 'new_rotated_refresh',
            },
          }),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      final response = await dio.get('/protected-resource');

      expect(response.statusCode, equals(200));
      expect(response.data['data'], equals('success_after_refresh'));
      expect(requestAttempts, equals(2));
      expect(storage.access, equals('new_rotated_access'));
      expect(storage.refresh, equals('new_rotated_refresh'));
    });

    test('On refresh failure (401/403): triggers onSessionExpired and clears tokens', () async {
      final storage = MockTokenStorage(access: 'expired_access', refresh: 'revoked_refresh');
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

      bool sessionExpiredCalled = false;

      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          refreshDio: refreshDio,
          tokenStorage: storage,
          refreshUrl: '/auth/refresh',
          onSessionExpired: () async {
            sessionExpiredCalled = true;
          },
        ),
      );

      dio.httpClientAdapter = MockHttpAdapter((options) async {
        return ResponseBody.fromString(
          jsonEncode({'error': 'Unauthorized'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      refreshDio.httpClientAdapter = MockHttpAdapter((options) async {
        return ResponseBody.fromString(
          jsonEncode({'error': 'Invalid refresh token'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      try {
        await dio.get('/protected-resource');
      } catch (_) {}

      expect(sessionExpiredCalled, isTrue);
      expect(storage.access, isNull);
      expect(storage.refresh, isNull);
    });
  });
}
