import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

import '../logging/app_logger.dart';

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
    final isSampleItemsRequest = options.path == '/sample-items';

    if (!_useDemoData || !isSampleItemsRequest) {
      super.onRequest(options, handler);
      return;
    }

    unawaited(_resolveSampleItems(options, handler));
  }

  Future<void> _resolveSampleItems(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final rawJson = await rootBundle.loadString(
      'assets/mock/sample_items.json',
    );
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
