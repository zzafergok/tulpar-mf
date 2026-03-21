import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_config.dart';
import '../../features/explorer/explorer_screen.dart';
import '../../features/home/presentation/screens/auth_screen.dart';
import '../../features/home/presentation/screens/explore_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/screens/notification_screen.dart';
import '../../features/home/presentation/screens/onboarding_screen.dart';
import '../../features/home/presentation/screens/profile_screen.dart';
import '../../features/home/presentation/screens/search_results_screen.dart';
import '../../features/home/presentation/screens/settings_screen.dart';
import '../../features/home/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/screens/task_detail_screen.dart';
import '../../features/home/presentation/screens/task_feed_screen.dart';
import '../../features/sample_items/presentation/screens/sample_items_screen.dart';
import '../shell/app_shell.dart';
import 'app_routes.dart';

part 'app_route_data.g.dart';

/// Fade transition builder equivalent to the manual one replaced in app_router.dart
CustomTransitionPage<void> _buildFadePage(
    BuildContext context, GoRouterState state, Widget child) {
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

@TypedGoRoute<AuthRouteData>(path: RoutePaths.auth)
class AuthRouteData extends GoRouteData with $AuthRouteData {
  const AuthRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) => const AuthScreen();
}

@TypedGoRoute<OnboardingRouteData>(path: RoutePaths.onboarding)
class OnboardingRouteData extends GoRouteData with $OnboardingRouteData {
  const OnboardingRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const OnboardingScreen();
}

@TypedGoRoute<DetailRouteData>(path: '${RoutePaths.detail}/:taskId')
class DetailRouteData extends GoRouteData with $DetailRouteData {
  const DetailRouteData({required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const TaskDetailScreen();
}

@TypedGoRoute<SettingsRouteData>(path: RoutePaths.settings)
class SettingsRouteData extends GoRouteData with $SettingsRouteData {
  const SettingsRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsScreen();
}

@TypedGoRoute<NotificationsRouteData>(path: RoutePaths.notifications)
class NotificationsRouteData extends GoRouteData with $NotificationsRouteData {
  const NotificationsRouteData();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const NotificationScreen();
}

@TypedGoRoute<SearchResultsRouteData>(path: RoutePaths.searchResults)
class SearchResultsRouteData extends GoRouteData with $SearchResultsRouteData {
  const SearchResultsRouteData({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SearchResultsScreen();
}

// -----------------------------------------------------------------------------
// Shell Routes
// -----------------------------------------------------------------------------

@TypedShellRoute<AppShellRouteData>(
  routes: [
    TypedGoRoute<HomeRouteData>(path: RoutePaths.home),
    TypedGoRoute<ExploreRouteData>(path: RoutePaths.explore),
    TypedGoRoute<TaskFeedRouteData>(path: RoutePaths.taskFeed),
    TypedGoRoute<SampleItemsRouteData>(path: RoutePaths.sampleItems),
    TypedGoRoute<ProfileRouteData>(path: RoutePaths.profile),
    TypedGoRoute<ComponentExplorerRouteData>(path: RoutePaths.componentExplorer),
  ],
)
class AppShellRouteData extends ShellRouteData {
  const AppShellRouteData();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    Widget navigator,
  ) {
    return AppShell(child: navigator);
  }
}

class HomeRouteData extends GoRouteData with $HomeRouteData {
  const HomeRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const HomeScreen());
}

class ExploreRouteData extends GoRouteData with $ExploreRouteData {
  const ExploreRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const ExploreScreen());
}

class TaskFeedRouteData extends GoRouteData with $TaskFeedRouteData {
  const TaskFeedRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const TaskFeedScreen());
}

class SampleItemsRouteData extends GoRouteData with $SampleItemsRouteData {
  const SampleItemsRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const SampleItemsScreen());
}

class ProfileRouteData extends GoRouteData with $ProfileRouteData {
  const ProfileRouteData();
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      _buildFadePage(context, state, const ProfileScreen());
}

class ComponentExplorerRouteData extends GoRouteData with $ComponentExplorerRouteData {
  const ComponentExplorerRouteData();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    // Note: To preserve the AppConfig.showExplorer check natively at the route tree level,
    // we return either the explorer screen or a fallback depending on AppConfig.
    // However, it's safer to always provide the route and redirect if disabled.
    return _buildFadePage(
      context,
      state,
      AppConfig.showExplorer ? const ExplorerScreen() : const HomeScreen(),
    );
  }

  @override
  String? redirect(BuildContext context, GoRouterState state) {
    if (!AppConfig.showExplorer) {
      return RoutePaths.home;
    }
    return null;
  }
}
