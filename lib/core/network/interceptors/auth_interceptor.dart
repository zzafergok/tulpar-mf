import 'package:dio/dio.dart';
import '../../storage/app_preferences.dart';

/// JWT tabanlı yetkilendirme ve token refresh işlemlerini yöneten interceptor.
/// 
/// [QueuedInterceptor] kullanılarak 401 hatalarında istekler kuyruğa alınır 
/// ve token yenileme işlemi tamamlanana kadar bekletilir.
class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor(this._preferences, this._dio);

  final AppPreferences _preferences;
  final Dio _dio;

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
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    // Sadece 401 (Unauthorized) hatalarında refresh dene.
    if (err.response?.statusCode == 401) {
      final refreshToken = _preferences.refreshToken;

      if (refreshToken != null && refreshToken.isNotEmpty) {
        try {
          // TODO: Gerçek projede burada refresh token isteği atılmalı.
          // final response = await _dio.post('/auth/refresh', data: {'refresh': refreshToken});
          // final newToken = response.data['access'];
          // await _preferences.setAccessToken(newToken);

          // Mock Başarılı refresh simülasyonu:
          const mockNewToken = 'new_mock_token';
          await _preferences.setAccessToken(mockNewToken);

          // Orijinal isteği yeni token ile tekrar et.
          final options = err.requestOptions;
          options.headers['Authorization'] = 'Bearer $mockNewToken';
          
          final response = await _dio.fetch<dynamic>(options);
          return handler.resolve(response);
        } catch (e) {
          // Refresh fail olursa kullanıcıyı çıkışa zorla veya hata döndür.
          await _preferences.setAccessToken(null);
          await _preferences.setRefreshToken(null);
          return handler.next(err);
        }
      }
    }
    
    return handler.next(err);
  }
}
