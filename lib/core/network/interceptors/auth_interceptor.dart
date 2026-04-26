import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../storage/app_preferences.dart';

/// JWT tabanlı yetkilendirme ve token refresh işlemlerini yöneten interceptor.
///
/// Bu template sürümünde yalnızca mevcut access token varsa header ekler ve
/// 401 durumunda yerel tokenları temizleyerek üst katmanın yeniden giriş
/// akışı başlatmasına izin verir.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this._preferences, {VoidCallback? onUnauthenticated})
    : _onUnauthenticated = onUnauthenticated;

  final AppPreferences _preferences;
  final VoidCallback? _onUnauthenticated;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _preferences.accessToken;

    // Eğer token varsa Authorization header'ını ekle.
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final accessToken = _preferences.accessToken;
      final refreshToken = _preferences.refreshToken;
      final hasStoredToken =
          (accessToken != null && accessToken.isNotEmpty) ||
          (refreshToken != null && refreshToken.isNotEmpty);

      if (hasStoredToken) {
        await _preferences.setAccessToken(null);
        await _preferences.setRefreshToken(null);
        _onUnauthenticated?.call();
      }
    }

    return handler.next(err);
  }
}
