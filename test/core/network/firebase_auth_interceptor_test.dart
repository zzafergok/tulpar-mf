import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_template/core/network/app_interceptors.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FirebaseAuthInterceptor', () {
    test('adds bearer token when Firebase token exists', () async {
      final adapter = _FakeHttpClientAdapter();
      final dio = Dio(BaseOptions(baseUrl: 'https://example.com'))
        ..httpClientAdapter = adapter
        ..interceptors.add(
          FirebaseAuthInterceptor(
            tokenSource: const _FakeFirebaseIdTokenSource('firebase-token'),
          ),
        );

      await dio.get<void>('/protected');

      expect(
        adapter.lastOptions?.headers['Authorization'],
        'Bearer firebase-token',
      );
    });

    test('calls unauthenticated callback on 401 responses', () async {
      var didUnauthenticate = false;
      final dio = Dio(BaseOptions(baseUrl: 'https://example.com'))
        ..httpClientAdapter = _FakeHttpClientAdapter(statusCode: 401)
        ..interceptors.add(
          FirebaseAuthInterceptor(
            tokenSource: const _FakeFirebaseIdTokenSource(null),
            onUnauthenticated: () => didUnauthenticate = true,
          ),
        );

      await expectLater(
        dio.get<void>('/protected'),
        throwsA(isA<DioException>()),
      );
      expect(didUnauthenticate, isTrue);
    });
  });
}

class _FakeFirebaseIdTokenSource implements FirebaseIdTokenSource {
  const _FakeFirebaseIdTokenSource(this.token);

  final String? token;

  @override
  Future<String?> getIdToken() async => token;
}

class _FakeHttpClientAdapter implements HttpClientAdapter {
  _FakeHttpClientAdapter({this.statusCode = 200});

  final int statusCode;
  RequestOptions? lastOptions;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastOptions = options;
    return ResponseBody.fromString(
      '{}',
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
