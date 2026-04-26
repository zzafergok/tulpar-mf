import 'package:dio/dio.dart';
import 'package:flutter_template/core/network/interceptors/auth_interceptor.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

void main() {
  test(
    '401 responses clear stored tokens and notify auth state owner',
    () async {
      final fakePreferences = FakeAppPreferences(
        initialValues: {
          'accessToken': 'access-token',
          'refreshToken': 'refresh-token',
        },
      );
      var didNotifyUnauthenticated = false;

      final dio = Dio();
      dio.interceptors
        ..add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              handler.reject(
                DioException(
                  requestOptions: options,
                  response: Response<void>(
                    requestOptions: options,
                    statusCode: 401,
                  ),
                ),
                true,
              );
            },
          ),
        )
        ..add(
          AuthInterceptor(
            fakePreferences,
            onUnauthenticated: () => didNotifyUnauthenticated = true,
          ),
        );

      await expectLater(
        dio.get<void>('/protected'),
        throwsA(isA<DioException>()),
      );

      expect(fakePreferences.accessToken, isNull);
      expect(fakePreferences.refreshToken, isNull);
      expect(didNotifyUnauthenticated, true);
    },
  );

  test('adds an authorization header when an access token exists', () async {
    final fakePreferences = FakeAppPreferences(
      initialValues: {'accessToken': 'access-token'},
    );
    late RequestOptions capturedOptions;

    final dio = Dio();
    dio.interceptors
      ..add(AuthInterceptor(fakePreferences))
      ..add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            capturedOptions = options;
            handler.reject(DioException(requestOptions: options));
          },
        ),
      );

    await expectLater(
      dio.get<void>('/protected'),
      throwsA(isA<DioException>()),
    );

    expect(capturedOptions.headers['Authorization'], 'Bearer access-token');
  });
}
