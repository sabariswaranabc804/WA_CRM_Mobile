import 'package:dio/dio.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';

class ApiClient {
  final Dio _dio;
  final AuthInterceptor? authInterceptor;

  ApiClient(this._dio, {this.authInterceptor});

  Dio get dio => _dio;

  void resetAuthSession() {
    authInterceptor?.resetSession();
  }

  void markSignedOut() {
    authInterceptor?.markSignedOut();
  }

  Future<bool> refreshAccessToken() async {
    final interceptor = authInterceptor;
    if (interceptor == null) return false;
    try {
      final token = await interceptor.refreshAccessToken();
      return token.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<dynamic> getApiConnection({
    required String url,
   dynamic queryParameters,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: Options(
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<String> getRawTextApiConnection({
    required String url,
    dynamic queryParameters,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.get<String>(
        url,
        queryParameters: queryParameters,
        options: Options(
          responseType: ResponseType.plain,
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );
      return response.data ?? '';
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<List<int>> getBytesApiConnection({
    required String url,
    dynamic queryParameters,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.get<List<int>>(
        url,
        queryParameters: queryParameters,
        options: Options(
          responseType: ResponseType.bytes,
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );
      return response.data ?? const <int>[];
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<dynamic> postApiConnection({
    required String url,
    required dynamic params,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: params,
        options: Options(
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<dynamic> postMultipartApiConnection({
    required String url,
    required FormData formData,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: formData,
        options: Options(
          contentType: 'multipart/form-data',
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<dynamic> patchApiConnection({
    required String url,
    required dynamic params,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.patch(
        url,
        data: params,
        options: Options(
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<dynamic> putApiConnection({
    required String url,
    required dynamic params,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.put(
        url,
        data: params,
        options: Options(
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<dynamic> deleteApiConnection({
    required String url,
    bool requiresAuth = true,
  }) async {
    try {
      final response = await _dio.delete(
        url,
        options: Options(
          extra: {
            'requiresAuth': requiresAuth,
          },
        ),
      );

      return response.data;
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
