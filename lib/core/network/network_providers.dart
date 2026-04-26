import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/app_config.dart';
import '../auth/auth_providers.dart';
import '../logging/logging_providers.dart';
import '../storage/app_preferences.dart';
import 'api_client.dart';
import 'app_interceptors.dart';
import 'interceptors/auth_interceptor.dart';

final dioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  final logger = ref.watch(appLoggerProvider);
  final prefs = ref.watch(appPreferencesProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 10),
    ),
  );

  dio.interceptors.addAll([
    AuthInterceptor(
      prefs,
      onUnauthenticated: () {
        ref
          ..invalidate(authStatusProvider)
          ..invalidate(authControllerProvider);
      },
    ),
    DemoDataInterceptor(config.useDemoData),
    AppLogInterceptor(logger, config.enableLogging),
  ]);

  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioProvider));
});
