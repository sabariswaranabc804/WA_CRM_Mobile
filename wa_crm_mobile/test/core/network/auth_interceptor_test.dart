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

    test('Concurrent 401s share single refresh POST & resetSession prevents stale token save', () async {
      final storage = MockTokenStorage(access: 'expired_access', refresh: 'valid_refresh');
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

      final interceptor = AuthInterceptor(
        dio: dio,
        refreshDio: refreshDio,
        tokenStorage: storage,
        refreshUrl: '/auth/refresh',
      );
      dio.interceptors.add(interceptor);

      int refreshCalls = 0;
      dio.httpClientAdapter = MockHttpAdapter((options) async {
        if (options.headers['Authorization'] == 'Bearer expired_access') {
          return ResponseBody.fromString(
            jsonEncode({'error': 'Unauthorized'}),
            401,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          );
        }
        return ResponseBody.fromString(
          jsonEncode({'ok': true}),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      refreshDio.httpClientAdapter = MockHttpAdapter((options) async {
        refreshCalls++;
        await Future<void>.delayed(const Duration(milliseconds: 25));
        return ResponseBody.fromString(
          jsonEncode({
            'success': true,
            'data': {
              'accessToken': 'fresh_access',
              'refreshToken': 'fresh_refresh',
            },
          }),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      final responses = await Future.wait([
        dio.get('/a'),
        dio.get('/b'),
      ]);

      expect(refreshCalls, equals(1));
      expect(responses[0].statusCode, equals(200));
      expect(responses[1].statusCode, equals(200));
      expect(storage.access, equals('fresh_access'));
      expect(storage.refresh, equals('fresh_refresh'));

      // Now simulate logout (resetSession + clearTokens) while a refresh is in flight
      storage.access = 'expired_2';
      storage.refresh = 'refresh_2';
      final refreshFuture = interceptor.refreshAccessToken();
      await Future<void>.delayed(const Duration(milliseconds: 5));
      interceptor.resetSession();
      await storage.clearTokens();

      await expectLater(refreshFuture, throwsA(isA<StateError>()));
      expect(storage.access, isNull);
      expect(storage.refresh, isNull);
    });

    test('Concurrent 401s with expired refresh fire onSessionExpired once', () async {
      final storage = MockTokenStorage(access: 'expired', refresh: 'expired_refresh');
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

      int expiredCallbacks = 0;
      dio.interceptors.add(
        AuthInterceptor(
          dio: dio,
          refreshDio: refreshDio,
          tokenStorage: storage,
          refreshUrl: '/auth/refresh',
          onSessionExpired: () async {
            await Future<void>.delayed(const Duration(milliseconds: 20));
            expiredCallbacks++;
          },
        ),
      );

      dio.httpClientAdapter = MockHttpAdapter((_) async {
        return ResponseBody.fromString(
          jsonEncode({'error': 'Unauthorized'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      refreshDio.httpClientAdapter = MockHttpAdapter((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        return ResponseBody.fromString(
          jsonEncode({
            'success': false,
            'error': {'code': 'UNAUTHORIZED', 'message': 'Invalid refresh token'},
          }),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      await Future.wait([
        dio.get('/one').catchError((_) => Response(requestOptions: RequestOptions(path: '/one'))),
        dio.get('/two').catchError((_) => Response(requestOptions: RequestOptions(path: '/two'))),
      ]);

      expect(expiredCallbacks, equals(1));
      expect(storage.access, isNull);
      expect(storage.refresh, isNull);
    });

    test('After markSignedOut: late 401 responses never call refresh or onSessionExpired', () async {
      final storage = MockTokenStorage(access: null, refresh: null);
      final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

      int expiredCallbacks = 0;
      int refreshCalls = 0;
      final interceptor = AuthInterceptor(
        dio: dio,
        refreshDio: refreshDio,
        tokenStorage: storage,
        refreshUrl: '/auth/refresh',
        onSessionExpired: () async {
          expiredCallbacks++;
        },
      );
      dio.interceptors.add(interceptor);

      dio.httpClientAdapter = MockHttpAdapter((_) async {
        return ResponseBody.fromString(
          jsonEncode({'error': 'Unauthorized'}),
          401,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      });

      refreshDio.httpClientAdapter = MockHttpAdapter((_) async {
        refreshCalls++;
        return ResponseBody.fromString('{}', 401);
      });

      interceptor.markSignedOut();

      try {
        await dio.get('/in-flight-after-logout');
      } catch (_) {}

      expect(refreshCalls, equals(0));
      expect(expiredCallbacks, equals(0));
    });

    test(
      'Transient 500 on /auth/refresh does not trigger onSessionExpired or clear tokens',
      () async {
        final storage = MockTokenStorage(
          access: 'expired_access',
          refresh: 'valid_refresh',
        );
        final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));
        final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.example.com'));

        int expiredCallbacks = 0;
        final interceptor = AuthInterceptor(
          dio: dio,
          refreshDio: refreshDio,
          tokenStorage: storage,
          refreshUrl: '/auth/refresh',
          onSessionExpired: () async {
            expiredCallbacks++;
          },
        );
        dio.interceptors.add(interceptor);

        dio.httpClientAdapter = MockHttpAdapter(
          (_) async => ResponseBody.fromString(
            jsonEncode({'error': 'Unauthorized'}),
            401,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          ),
        );

        refreshDio.httpClientAdapter = MockHttpAdapter(
          (_) async => ResponseBody.fromString(
            jsonEncode({'error': 'Internal Server Error'}),
            500,
            headers: {
              Headers.contentTypeHeader: [Headers.jsonContentType],
            },
          ),
        );

        await expectLater(dio.get('/protected-resource'), throwsA(isA<DioException>()));
        expect(expiredCallbacks, equals(0));
        expect(await storage.getRefreshToken(), equals('valid_refresh'));
      },
    );
  });
}
