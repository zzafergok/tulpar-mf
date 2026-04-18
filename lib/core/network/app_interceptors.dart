import 'dart:async';

import 'package:dio/dio.dart';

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

  static const List<Map<String, Object>> _sampleItems = <Map<String, Object>>[
    {
      'id': 'item-001',
      'title': 'Bootstrap application shell',
      'summary':
          'Tiny entrypoints, isolated bootstrap, and provider overrides.',
      'isEnabled': true,
      'updatedAt': '2026-03-19T10:00:00.000Z',
    },
    {
      'id': 'item-002',
      'title': 'Add feature-first clean boundaries',
      'summary': 'Separate data, domain, and presentation inside each feature.',
      'isEnabled': true,
      'updatedAt': '2026-03-19T10:30:00.000Z',
    },
    {
      'id': 'item-003',
      'title': 'Ship tests and CI defaults',
      'summary':
          'Unit, widget, integration smoke tests and CI workflow included.',
      'isEnabled': false,
      'updatedAt': '2026-03-19T11:00:00.000Z',
    },
  ];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final isSampleItemsRequest = options.path == '/sample-items';

    if (!_useDemoData || !isSampleItemsRequest) {
      super.onRequest(options, handler);
      return;
    }

    Future<void>.delayed(const Duration(milliseconds: 250), () {
      handler.resolve(
        Response<List<dynamic>>(
          requestOptions: options,
          data: _sampleItems,
          statusCode: 200,
        ),
      );
    });
  }
}
