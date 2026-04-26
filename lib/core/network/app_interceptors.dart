import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

import '../logging/app_logger.dart';

class NetworkRetryPolicy {
  const NetworkRetryPolicy({
    this.maxAttempts = 3,
    this.baseDelay = const Duration(milliseconds: 250),
  });

  final int maxAttempts;
  final Duration baseDelay;

  bool shouldRetry(DioException error, int attempt) {
    if (attempt >= maxAttempts) return false;

    final method = error.requestOptions.method.toUpperCase();
    final isIdempotent = const {'GET', 'HEAD', 'OPTIONS'}.contains(method);
    final isExplicitlyRetryable =
        error.requestOptions.extra['retryable'] == true;
    if (!isIdempotent && !isExplicitlyRetryable) return false;

    final statusCode = error.response?.statusCode;
    if (statusCode == null) {
      return error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.unknown;
    }

    return statusCode == 408 || statusCode == 429 || statusCode >= 500;
  }

  Duration delayFor(int attempt) {
    final multiplier = 1 << (attempt - 1);
    return baseDelay * multiplier;
  }
}

class NetworkRetryInterceptor extends Interceptor {
  NetworkRetryInterceptor({
    required Dio dio,
    required AppLogger logger,
    this.policy = const NetworkRetryPolicy(),
  }) : _dio = dio,
       _logger = logger;

  final Dio _dio;
  final AppLogger _logger;
  final NetworkRetryPolicy policy;

  static const _attemptKey = 'retryAttempt';

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    unawaited(_retry(err, handler));
  }

  Future<void> _retry(DioException err, ErrorInterceptorHandler handler) async {
    final attempt = (err.requestOptions.extra[_attemptKey] as int? ?? 0) + 1;
    if (!policy.shouldRetry(err, attempt)) {
      handler.next(err);
      return;
    }

    final delay = policy.delayFor(attempt);
    _logger.warning(
      'Retrying ${err.requestOptions.method} ${err.requestOptions.uri} '
      'after ${delay.inMilliseconds}ms (attempt $attempt/${policy.maxAttempts}).',
    );
    await Future<void>.delayed(delay);

    try {
      final retryOptions = err.requestOptions..extra[_attemptKey] = attempt;
      final response = await _dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } on DioException catch (error) {
      handler.next(error);
    } catch (error, stackTrace) {
      handler.next(
        DioException(
          requestOptions: err.requestOptions,
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}

class AppLogInterceptor extends Interceptor {
  AppLogInterceptor(this._logger, this._enableLogging);

  final AppLogger _logger;
  final bool _enableLogging;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_enableLogging) {
      _logger.info('🌐 [REQUEST] ${options.method} ${options.uri}');
      if (options.data != null) {
        _logger.debug('📦 Data: ${options.data}');
      }
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    if (_enableLogging) {
      _logger.info(
        '✅ [RESPONSE] ${response.statusCode} ${response.requestOptions.uri}',
      );
    }
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (_enableLogging) {
      _logger.error(
        '❌ [ERROR] ${err.response?.statusCode} ${err.requestOptions.uri}',
        error: err,
        stackTrace: err.stackTrace,
      );
    }
    super.onError(err, handler);
  }
}

class DemoDataInterceptor extends Interceptor {
  DemoDataInterceptor(this._useDemoData);

  final bool _useDemoData;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final isDemoItemsRequest = options.path == '/demo-items';

    if (!_useDemoData || !isDemoItemsRequest) {
      super.onRequest(options, handler);
      return;
    }

    unawaited(_resolveDemoItems(options, handler));
  }

  Future<void> _resolveDemoItems(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final rawJson = await rootBundle.loadString('assets/mock/demo_items.json');
    final data = jsonDecode(rawJson);

    handler.resolve(
      Response<List<dynamic>>(
        requestOptions: options,
        data: data is List ? data : const <dynamic>[],
        statusCode: 200,
      ),
    );
  }
}

abstract interface class FirebaseIdTokenSource {
  Future<String?> getIdToken();
}

class FirebaseAuthIdTokenSource implements FirebaseIdTokenSource {
  const FirebaseAuthIdTokenSource();

  @override
  Future<String?> getIdToken() async {
    if (Firebase.apps.isEmpty) return null;

    final user = FirebaseAuth.instance.currentUser;
    return user?.getIdToken();
  }
}

class FirebaseAuthInterceptor extends Interceptor {
  FirebaseAuthInterceptor({
    required FirebaseIdTokenSource tokenSource,
    void Function()? onUnauthenticated,
  }) : _tokenSource = tokenSource,
       _onUnauthenticated = onUnauthenticated;

  final FirebaseIdTokenSource _tokenSource;
  final void Function()? _onUnauthenticated;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    unawaited(_attachToken(options, handler));
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      _onUnauthenticated?.call();
    }
    super.onError(err, handler);
  }

  Future<void> _attachToken(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _tokenSource.getIdToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (_) {
      // The template must keep working before Firebase is configured.
    }

    handler.next(options);
  }
}
