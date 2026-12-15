import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wa_crm_mobile/core/network/api_exception.dart';

void main() {
  test('ApiException.fromDio extracts nested error.message and details', () {
    final dioError = DioException(
      requestOptions: RequestOptions(path: '/contacts/25989'),
      type: DioExceptionType.badResponse,
      response: Response(
        requestOptions: RequestOptions(path: '/contacts/25989'),
        statusCode: 400,
        data: {
          'success': false,
          'error': {
            'code': 'VALIDATION_ERROR',
            'message':
                'A masked value cannot be saved. Leave the field unchanged or enter the full value.',
            'details': [
              {
                'path': ['email'],
                'message': 'Masked value submitted',
              },
            ],
          },
        },
      ),
    );

    final ex = ApiException.fromDio(dioError);
    expect(ex.statusCode, 400);
    expect(ex.code, 'VALIDATION_ERROR');
    expect(
      ex.message,
      'A masked value cannot be saved. Leave the field unchanged or enter the full value.',
    );
  });
}
