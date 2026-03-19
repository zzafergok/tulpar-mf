import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../router/app_routes.dart';
import '../../shared/widgets/navigation/starkon_bottom_nav.dart';

class AppShell extends StatefulWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _calculateSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    if (location.startsWith(RoutePaths.explore)) return 1;
    if (location.startsWith(RoutePaths.taskFeed)) return 2;
    if (location.startsWith(RoutePaths.profile)) return 3;
    if (location.startsWith(RoutePaths.home)) return 0;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go(RoutePaths.home);
        break;
      case 1:
        context.go(RoutePaths.explore);
        break;
      case 2:
        context.go(RoutePaths.taskFeed);
        break;
      case 3:
        context.go(RoutePaths.profile);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = _calculateSelectedIndex(context);

    return Scaffold(
      extendBody: true,
      body: widget.child,
      bottomNavigationBar: StarkonBottomNav(
        currentIndex: selectedIndex,
        onTap: (index) => _onItemTapped(index, context),
        items: const [
          StarkonBottomNavItem(
            icon: Icon(Icons.home_filled),
            label: 'Home',
          ),
          StarkonBottomNavItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          StarkonBottomNavItem(
            icon: Icon(Icons.task_alt),
            label: 'Tasks',
          ),
          StarkonBottomNavItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
