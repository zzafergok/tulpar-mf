import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'app_route_data.dart';
import 'app_routes.dart';
import '../../core/auth/auth_state_provider.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final goRouterProvider = Provider<GoRouter>((ref) {
  // Auth durumunu dinliyoruz.
  final authStatus = ref.watch(authStateProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.splash,
    routes: $appRoutes,
    
    // Auth durumu değiştiğinde GoRouter'ın redirect mekanizmasını tetiklemesini sağlar.
    refreshListenable: _RouterListenable(ref),

    redirect: (context, state) {
      final isSplash = state.matchedLocation == RoutePaths.splash;
      final isLoggingIn = state.matchedLocation == RoutePaths.onboarding; // Örnek login/onboarding path'i

      // 1. Initial durumda Splash'te kal.
      if (authStatus == AuthStatus.initial) return null;

      // 2. Giriş yapmamış kullanıcıyı korumalı alanlardan at veya Splash'ten Onboarding'e al.
      if (authStatus == AuthStatus.unauthenticated) {
        // Zaten onboarding üzerindeyse bir şey yapma.
        if (isLoggingIn) return null;
        // Korumalı bir yerdeyse veya Splash'teyse onboarding'e yönlendir.
        return RoutePaths.onboarding;
      }

      // 3. Giriş yapmış kullanıcıyı splash/login ekranında tutma, içeri al.
      if (authStatus == AuthStatus.authenticated) {
        if (isSplash || isLoggingIn) return RoutePaths.home;
      }

      // Değişiklik yoksa devam et.
      return null;
    },
  );
});

/// GoRouter'ın Riverpod provider'larındaki değişimleri dinleyebilmesi için 
/// ChangeNotifier köprüsü.
class _RouterListenable extends ChangeNotifier {
  _RouterListenable(this._ref) {
    // Auth durumundaki herhangi bir değişimde listener'ları tetikle.
    _ref.listen(authStateProvider, (_, __) => notifyListeners());
  }

  final Ref _ref;
}
