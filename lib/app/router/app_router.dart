import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_config.dart';
import '../../features/explorer/explorer_screen.dart';
import '../../features/sample_items/presentation/screens/sample_items_screen.dart';
import '../../features/starkon/presentation/screens/home_screen.dart';
import '../../features/starkon/presentation/screens/explore_screen.dart';
import '../../features/starkon/presentation/screens/profile_screen.dart';
import '../../features/starkon/presentation/screens/task_detail_screen.dart';
import '../../features/starkon/presentation/screens/task_feed_screen.dart';
import '../../features/starkon/presentation/screens/notification_screen.dart';
import '../../features/starkon/presentation/screens/settings_screen.dart';
import '../../features/starkon/presentation/screens/onboarding_screen.dart';
import '../../features/starkon/presentation/screens/auth_screen.dart';
import '../../features/starkon/presentation/screens/search_results_screen.dart';
import '../../features/starkon/presentation/screens/splash_screen.dart';
import '../shell/app_shell.dart';
import 'app_routes.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: RoutePaths.splash,
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: RoutePaths.home,
            pageBuilder: (context, state) =>
                _fadePage(key: state.pageKey, child: const HomeScreen()),
          ),
          GoRoute(
            path: RoutePaths.explore,
            pageBuilder: (context, state) =>
                _fadePage(key: state.pageKey, child: const ExploreScreen()),
          ),
          GoRoute(
            path: RoutePaths.taskFeed,
            pageBuilder: (context, state) =>
                _fadePage(key: state.pageKey, child: const TaskFeedScreen()),
          ),
          GoRoute(
            path: RoutePaths.sampleItems,
            pageBuilder: (context, state) =>
                _fadePage(key: state.pageKey, child: const SampleItemsScreen()),
          ),
          GoRoute(
            path: RoutePaths.profile,
            pageBuilder: (context, state) =>
                _fadePage(key: state.pageKey, child: const ProfileScreen()),
          ),
          if (AppConfig.showExplorer)
            GoRoute(
              path: RoutePaths.componentExplorer,
              pageBuilder: (context, state) =>
                  _fadePage(key: state.pageKey, child: const ExplorerScreen()),
            ),
        ],
      ),
      // Auth & Onboarding (Out of Shell)
      GoRoute(
        path: RoutePaths.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RoutePaths.auth,
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      // Detail & Settings (Usually Pushed Over Shell)
      GoRoute(
        path: RoutePaths.detail,
        builder: (context, state) => const TaskDetailScreen(),
      ),
      GoRoute(
        path: RoutePaths.notifications,
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        path: RoutePaths.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.searchResults,
        builder: (context, state) => const SearchResultsScreen(),
      ),
    ],
  );
});

CustomTransitionPage<void> _fadePage({
  required LocalKey key,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: key,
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
