import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/system_ui_style.dart';
import '../../core/widgets/index.dart';
import '../router/app_route_data.dart';
import '../router/app_routes.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _calculateSelectedIndex(BuildContext context, bool showExplorer) {
    final location = GoRouterState.of(
      context,
    ).uri.path.replaceAll(RegExp(r'\/$'), '');

    if (location == RoutePaths.profile.replaceAll(RegExp(r'\/$'), '')) return 1;
    if (showExplorer &&
        location ==
            RoutePaths.componentExplorer.replaceAll(RegExp(r'\/$'), '')) {
      return 2;
    }
    if (location == RoutePaths.home.replaceAll(RegExp(r'\/$'), '')) return 0;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context, bool showExplorer) {
    switch (index) {
      case 0:
        const HomeRouteData().go(context);
        return;
      case 1:
        const ProfileRouteData().go(context);
        return;
      case 2:
        if (showExplorer) {
          const ComponentExplorerRouteData().go(context);
        }
        return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(appConfigProvider);
    final selectedIndex = _calculateSelectedIndex(context, config.showExplorer);
    final theme = Theme.of(context);
    final items = <AppBottomNavBarItem>[
      const AppBottomNavBarItem(
        icon: Icon(LucideIcons.layoutDashboard),
        label: 'Home',
      ),
      const AppBottomNavBarItem(
        icon: Icon(LucideIcons.circleUserRound),
        label: 'Profile',
      ),
      if (config.showExplorer)
        const AppBottomNavBarItem(
          icon: Icon(LucideIcons.blocks),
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
          onTap: (index) => _onItemTapped(index, context, config.showExplorer),
          items: items,
        ),
      ),
    );
  }
}
