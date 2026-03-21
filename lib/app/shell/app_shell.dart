import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/system_ui_style.dart';
import '../../core/widgets/index.dart';
import '../router/app_route_data.dart';
import '../router/app_routes.dart';

class AppShell extends StatefulWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _calculateSelectedIndex(BuildContext context) {
    final location =
        GoRouterState.of(context).uri.path.replaceAll(RegExp(r'\/$'), '');

    if (location == RoutePaths.explore.replaceAll(RegExp(r'\/$'), '')) return 1;
    if (location == RoutePaths.taskFeed.replaceAll(RegExp(r'\/$'), '')) return 2;
    if (location == RoutePaths.sampleItems.replaceAll(RegExp(r'\/$'), '')) {
      return 3;
    }
    if (location == RoutePaths.profile.replaceAll(RegExp(r'\/$'), '')) return 4;
    if (AppConfig.showExplorer &&
        location ==
            RoutePaths.componentExplorer.replaceAll(RegExp(r'\/$'), '')) {
      return 5;
    }
    if (location == RoutePaths.home.replaceAll(RegExp(r'\/$'), '')) return 0;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        const HomeRouteData().go(context);
        return;
      case 1:
        const ExploreRouteData().go(context);
        return;
      case 2:
        const TaskFeedRouteData().go(context);
        return;
      case 3:
        const SampleItemsRouteData().go(context);
        return;
      case 4:
        const ProfileRouteData().go(context);
        return;
      case 5:
        if (AppConfig.showExplorer) {
          const ComponentExplorerRouteData().go(context);
        }
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final selectedIndex = _calculateSelectedIndex(context);
    final theme = Theme.of(context);
    final items = <AppBottomNavBarItem>[
      const AppBottomNavBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
      const AppBottomNavBarItem(icon: Icon(Icons.explore), label: 'Explore'),
      const AppBottomNavBarItem(icon: Icon(Icons.task_alt), label: 'Tasks'),
      AppBottomNavBarItem(
        icon: const Icon(Icons.grid_view_rounded),
        label: localizations.sampleItemsTitle,
      ),
      const AppBottomNavBarItem(icon: Icon(Icons.person), label: 'Profile'),
      if (AppConfig.showExplorer)
        const AppBottomNavBarItem(
          icon: Icon(Icons.widgets_outlined),
          label: 'Explorer',
        ),
    ];

    return AnnotatedRegion(
      value: appSystemUiOverlayStyle(theme),
      child: Scaffold(
        extendBody: true,
        body: widget.child,
        bottomNavigationBar: AppBottomNavBar(
          currentIndex: selectedIndex,
          onTap: (index) => _onItemTapped(index, context),
          items: items,
        ),
      ),
    );
  }
}
