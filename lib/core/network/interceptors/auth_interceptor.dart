import 'package:dio/dio.dart';

import '../../storage/app_preferences.dart';

/// JWT tabanlı yetkilendirme ve token refresh işlemlerini yöneten interceptor.
///
/// Bu template sürümünde yalnızca mevcut access token varsa header ekler ve
/// 401 durumunda yerel tokenları temizleyerek üst katmanın yeniden giriş
/// akışı başlatmasına izin verir.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this._preferences);

  final AppPreferences _preferences;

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
      final refreshToken = _preferences.refreshToken;

      if (refreshToken != null && refreshToken.isNotEmpty) {
        await _preferences.setAccessToken(null);
        await _preferences.setRefreshToken(null);
      }
    }

    return handler.next(err);
  }
}
