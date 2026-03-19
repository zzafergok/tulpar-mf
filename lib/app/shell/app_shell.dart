import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_spacing.dart';
import '../router/app_routes.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 1120;
        final destinations = [
          _ShellDestination(
            id: 'home',
            label: 'Home',
            icon: Icons.home_outlined,
            selectedIcon: Icons.home_rounded,
            isSelected: location == const OverviewRoute().location,
            onTap: () => const OverviewRoute().go(context),
          ),
          _ShellDestination(
            id: 'collection',
            label: 'Collection',
            icon: Icons.search_outlined,
            selectedIcon: Icons.search_rounded,
            isSelected: location == const SampleItemsRoute().location,
            onTap: () => const SampleItemsRoute().go(context),
          ),
          _ShellDestination(
            id: 'settings',
            label: 'Settings',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            isSelected: location == const SettingsRoute().location,
            onTap: () => const SettingsRoute().go(context),
          ),
        ];

        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
            statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: isDark
                ? Brightness.light
                : Brightness.dark,
          ),
          child: Scaffold(
            backgroundColor: theme.scaffoldBackgroundColor,
            appBar: isWide
                ? _DesktopTopBar(destinations: destinations)
                : const _MobileTopBar(),
            body: SafeArea(
              top: false,
              bottom: false,
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 1120 : 720),
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      isWide ? AppSpacing.xl : AppSpacing.lg,
                      isWide ? AppSpacing.xl : AppSpacing.md,
                      isWide ? AppSpacing.xl : AppSpacing.lg,
                      0,
                    ),
                    child: child,
                  ),
                ),
              ),
            ),
            bottomNavigationBar: isWide
                ? null
                : _MobileBottomNav(destinations: destinations),
          ),
        );
      },
    );
  }
}

class _ShellDestination {
  const _ShellDestination({
    required this.id,
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
    required this.onTap,
  });

  final String id;
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;
}

class _MobileTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _MobileTopBar();

  @override
  Size get preferredSize => const Size.fromHeight(61);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 60,
      backgroundColor: theme.scaffoldBackgroundColor.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.96 : 0.98,
      ),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: AppSpacing.lg,
      title: Text(
        'Curated',
        style: theme.textTheme.titleLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(
          height: 1,
          color: theme.dividerColor.withValues(alpha: 0.08),
        ),
      ),
    );
  }
}

class _DesktopTopBar extends StatelessWidget implements PreferredSizeWidget {
  const _DesktopTopBar({required this.destinations});

  final List<_ShellDestination> destinations;

  @override
  Size get preferredSize => const Size.fromHeight(73);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 72,
      backgroundColor: theme.scaffoldBackgroundColor.withValues(
        alpha: theme.brightness == Brightness.dark ? 0.96 : 0.98,
      ),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: AppSpacing.xl,
      title: Text('Curated', style: theme.textTheme.headlineSmall),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: AppSpacing.xl),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final destination in destinations) ...[
                _DesktopNavItem(destination: destination),
                const SizedBox(width: AppSpacing.sm),
              ],
            ],
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(
          height: 1,
          color: theme.dividerColor.withValues(alpha: 0.08),
        ),
      ),
    );
  }
}

class _DesktopNavItem extends StatelessWidget {
  const _DesktopNavItem({required this.destination});

  final _ShellDestination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextButton(
      key: Key('top-nav-${destination.id}'),
      onPressed: destination.onTap,
      style: TextButton.styleFrom(
        foregroundColor: destination.isSelected
            ? theme.colorScheme.primary
            : theme.colorScheme.onSurface.withValues(alpha: 0.64),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        backgroundColor: destination.isSelected
            ? theme.colorScheme.primary.withValues(alpha: 0.08)
            : Colors.transparent,
      ),
      child: Text(destination.label),
    );
  }
}

class _MobileBottomNav extends StatelessWidget {
  const _MobileBottomNav({required this.destinations});

  final List<_ShellDestination> destinations;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Container(
        key: const Key('shell-bottom-nav'),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(
            alpha: isDark ? 0.94 : 0.98,
          ),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: theme.dividerColor.withValues(alpha: isDark ? 0.18 : 0.08),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.06),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            for (final destination in destinations)
              Expanded(child: _BottomNavItem(destination: destination)),
          ],
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({required this.destination});

  final _ShellDestination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = destination.isSelected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface.withValues(alpha: 0.45);

    return Semantics(
      button: true,
      selected: destination.isSelected,
      label: destination.label,
      child: Tooltip(
        message: destination.label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            key: Key('nav-${destination.id}'),
            onTap: destination.onTap,
            borderRadius: BorderRadius.circular(22),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    width: destination.isSelected ? 52 : 44,
                    height: 40,
                    decoration: BoxDecoration(
                      color: destination.isSelected
                          ? theme.colorScheme.primary.withValues(alpha: 0.12)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      destination.isSelected
                          ? destination.selectedIcon
                          : destination.icon,
                      color: color,
                      size: 22,
                    ),
                  ),
                  const SizedBox(height: 6),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    width: destination.isSelected ? 6 : 0,
                    height: 6,
                    decoration: BoxDecoration(
                      color: destination.isSelected
                          ? theme.colorScheme.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
