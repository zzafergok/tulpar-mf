import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_state_provider.g.dart';

/// App'in yetkilendirme durumlarını temsil eden enum.
enum AuthStatus {
  initial,
  authenticated,
  unauthenticated,
}

/// Basit bir authentication durum yönetimi sağlayan Notifier.
/// 
/// Gerçek projede bu sınıf bir repository'ye bağlanmalı ve 
/// token/user bilgilerini yönetmelidir.
@riverpod
class AuthState extends _$AuthState {
  @override
  AuthStatus build() {
    // Başlangıçta kullanıcıyı 'initial' (bilinmiyor) durumunda tutuyoruz.
    // Splash ekranı bu süreçte gösterilebilir.
    return AuthStatus.initial;
  }

  /// Kullanıcının giriş yaptığı (authenticated) durumu simüle eder.
  void login() {
    state = AuthStatus.authenticated;
  }

  /// Kullanıcının çıkış yaptığı (unauthenticated) durumu simüle eder.
  void logout() {
    state = AuthStatus.unauthenticated;
  }

  /// Başlangıç kontrolünü tamamlamış ama giriş yapmamış durumu simüle eder.
  void completeInitialCheck() {
    if (state == AuthStatus.initial) {
      state = AuthStatus.unauthenticated;
    }
  }
}

/// Sadece giriş yapmış olma durumuna hızlıca bakmak için bool provider.
@riverpod
bool isAuthenticated(Ref ref) {
  return ref.watch(authStateProvider) == AuthStatus.authenticated;
}
