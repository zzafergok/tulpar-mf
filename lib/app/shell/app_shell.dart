import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/system_ui_style.dart';
import '../../core/widgets/index.dart';
import '../router/app_routes.dart';

class AppShell extends StatefulWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    if (location.startsWith(RoutePaths.explore)) return 1;
    if (location.startsWith(RoutePaths.taskFeed)) return 2;
    if (location.startsWith(RoutePaths.sampleItems)) return 3;
    if (location.startsWith(RoutePaths.profile)) return 4;
    if (AppConfig.showExplorer &&
        location.startsWith(RoutePaths.componentExplorer)) {
      return 5;
    }
    if (location.startsWith(RoutePaths.home)) return 0;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go(RoutePaths.home);
        return;
      case 1:
        context.go(RoutePaths.explore);
        return;
      case 2:
        context.go(RoutePaths.taskFeed);
        return;
      case 3:
        context.go(RoutePaths.sampleItems);
        return;
      case 4:
        context.go(RoutePaths.profile);
        return;
      case 5:
        if (AppConfig.showExplorer) {
          context.go(RoutePaths.componentExplorer);
        }
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final selectedIndex = _calculateSelectedIndex(context);
    final theme = Theme.of(context);
    final items = <StarkonBottomNavItem>[
      const StarkonBottomNavItem(icon: Icon(Icons.home_filled), label: 'Home'),
      const StarkonBottomNavItem(icon: Icon(Icons.explore), label: 'Explore'),
      const StarkonBottomNavItem(icon: Icon(Icons.task_alt), label: 'Tasks'),
      StarkonBottomNavItem(
        icon: const Icon(Icons.grid_view_rounded),
        label: localizations.sampleItemsTitle,
      ),
      const StarkonBottomNavItem(icon: Icon(Icons.person), label: 'Profile'),
      if (AppConfig.showExplorer)
        const StarkonBottomNavItem(
          icon: Icon(Icons.widgets_outlined),
          label: 'Explorer',
        ),
    ];

    return AnnotatedRegion(
      value: starkonSystemUiOverlayStyle(theme),
      child: Scaffold(
        extendBody: true,
        body: widget.child,
        bottomNavigationBar: StarkonBottomNav(
          currentIndex: selectedIndex,
          onTap: (index) => _onItemTapped(index, context),
          items: items,
        ),
      ),
    );
  }
}
