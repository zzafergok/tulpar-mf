import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_config.dart';
import '../screens/not_found_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/explorer/explorer_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/notification_screen.dart';
import '../../features/home/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/profile_screen.dart';
import '../../features/home/presentation/screens/settings_screen.dart';
import '../../features/home/presentation/screens/splash_screen.dart';
import '../shell/app_shell.dart';
import 'app_routes.dart';

part 'app_route_data.g.dart';

/// Fade transition builder.
CustomTransitionPage<void> _buildFadePage(
  BuildContext context,
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 220),
    reverseTransitionDuration: const Duration(milliseconds: 150),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeIn),
        child: child,
      );
    },
  );
}

// -----------------------------------------------------------------------------
// Out of Shell Routes
// -----------------------------------------------------------------------------

@TypedGoRoute<SplashRouteData>(path: RoutePaths.splash)
class SplashRouteData extends GoRouteData with $SplashRouteData {
  const SplashRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SplashScreen();
}

@TypedGoRoute<SettingsRouteData>(path: RoutePaths.settings)
class SettingsRouteData extends GoRouteData with $SettingsRouteData {
  const SettingsRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsScreen();
}

@TypedGoRoute<OnboardingRouteData>(path: RoutePaths.onboarding)
class OnboardingRouteData extends GoRouteData with $OnboardingRouteData {
  const OnboardingRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const OnboardingScreen();
}

@TypedGoRoute<LoginRouteData>(path: RoutePaths.login)
class LoginRouteData extends GoRouteData with $LoginRouteData {
  const LoginRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const LoginScreen();
}

@TypedGoRoute<NotificationsRouteData>(path: RoutePaths.notifications)
class NotificationsRouteData extends GoRouteData with $NotificationsRouteData {
  const NotificationsRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationScreen();
}

@TypedGoRoute<NotFoundRouteData>(path: RoutePaths.notFound)
class NotFoundRouteData extends GoRouteData with $NotFoundRouteData {
  const NotFoundRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      NotFoundScreen(location: state.uri.queryParameters['from']);
}

// -----------------------------------------------------------------------------
// Shell Routes
// -----------------------------------------------------------------------------

@TypedShellRoute<AppShellRouteData>(
  routes: [
    TypedGoRoute<HomeRouteData>(path: RoutePaths.home),
    TypedGoRoute<ProfileRouteData>(path: RoutePaths.profile),
    TypedGoRoute<ComponentExplorerRouteData>(
      path: RoutePaths.componentExplorer,
    ),
  ],
)
class AppShellRouteData extends ShellRouteData {
  const AppShellRouteData();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return AppShell(child: navigator);
  }
}

class HomeRouteData extends GoRouteData with $HomeRouteData {
  const HomeRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const HomeScreen());
}

class ProfileRouteData extends GoRouteData with $ProfileRouteData {
  const ProfileRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const ProfileScreen());
}

class ComponentExplorerRouteData extends GoRouteData
    with $ComponentExplorerRouteData {
  const ComponentExplorerRouteData();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    final showExplorer = ProviderScope.containerOf(
      context,
    ).read(appConfigProvider).showExplorer;
    return _buildFadePage(
      context,
      state,
      showExplorer ? const ExplorerScreen() : const HomeScreen(),
    );
  }

  @override
  String? redirect(BuildContext context, GoRouterState state) {
    final showExplorer = ProviderScope.containerOf(
      context,
    ).read(appConfigProvider).showExplorer;
    if (!showExplorer) {
      return RoutePaths.home;
    }
    return null;
  }
}
