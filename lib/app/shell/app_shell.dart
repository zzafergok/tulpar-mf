import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config/app_config.dart';
import '../../core/theme/app_color_tokens.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_section_card.dart';
import '../router/app_routes.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    return LayoutBuilder(
      builder: (context, constraints) {
        final hasSidebar = constraints.maxWidth >= 1120;
        final destinations = [
          _ShellDestination(
            label: 'Home',
            icon: Icons.home_max_outlined,
            selectedIcon: Icons.home_max_rounded,
            isSelected: location == const OverviewRoute().location,
            onTap: () => const OverviewRoute().go(context),
          ),
          _ShellDestination(
            label: 'Collection',
            icon: Icons.search_rounded,
            selectedIcon: Icons.search_rounded,
            isSelected: location == const SampleItemsRoute().location,
            onTap: () => const SampleItemsRoute().go(context),
          ),
          _ShellDestination(
            label: 'Documentation',
            icon: Icons.bookmark_outline_rounded,
            selectedIcon: Icons.bookmark_rounded,
            isSelected: false,
            onTap: () => _showDocumentationSheet(context),
          ),
          _ShellDestination(
            label: 'Settings',
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
            isSelected: location == const SettingsRoute().location,
            onTap: () => const SettingsRoute().go(context),
          ),
        ];

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          drawer: hasSidebar
              ? null
              : Drawer(
                  width: 320,
                  child: SafeArea(
                    child: _NavigationMenu(destinations: destinations),
                  ),
                ),
          appBar: hasSidebar
              ? null
              : const PreferredSize(
                  preferredSize: Size.fromHeight(64),
                  child: _MobileTopBar(),
                ),
          body: Stack(
            children: [
              if (hasSidebar)
                Positioned.fill(
                  child: Row(
                    children: [
                      const _SidebarGlow(),
                      SizedBox(
                        width: 320,
                        child: SafeArea(
                          child: _NavigationMenu(destinations: destinations),
                        ),
                      ),
                      Expanded(
                        child: SafeArea(
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 1080),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  AppSpacing.xl,
                                  AppSpacing.xl,
                                  AppSpacing.xl,
                                  AppSpacing.xl,
                                ),
                                child: child,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                SafeArea(
                  top: false,
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppSpacing.lg,
                          AppSpacing.lg,
                          AppSpacing.lg,
                          0,
                        ),
                        child: child,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          bottomNavigationBar: hasSidebar
              ? null
              : _MobileBottomNav(destinations: destinations),
        );
      },
    );
  }
}

class _ShellDestination {
  const _ShellDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;
}

class _MobileTopBar extends StatelessWidget {
  const _MobileTopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.10),
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            Builder(
              builder: (context) {
                return IconButton(
                  onPressed: Scaffold.of(context).openDrawer,
                  icon: const Icon(Icons.menu_rounded),
                );
              },
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                'Curated',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            IconButton(
              onPressed: () => _showDocumentationSheet(context),
              icon: const Icon(Icons.shopping_bag_outlined),
            ),
          ],
        ),
      ),
    );
  }
}

class _MobileBottomNav extends StatelessWidget {
  const _MobileBottomNav({required this.destinations});

  final List<_ShellDestination> destinations;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.10),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final destination in destinations)
              _BottomNavItem(destination: destination),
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
        : theme.textTheme.bodyMedium?.color;

    return IconButton(
      key: Key('nav-${destination.label.toLowerCase()}'),
      onPressed: destination.onTap,
      icon: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            destination.isSelected
                ? destination.selectedIcon
                : destination.icon,
            color: color,
          ),
          const SizedBox(height: AppSpacing.xs),
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 4,
            height: 4,
            decoration: BoxDecoration(
              color: destination.isSelected
                  ? theme.colorScheme.primary
                  : Colors.transparent,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavigationMenu extends StatelessWidget {
  const _NavigationMenu({required this.destinations});

  final List<_ShellDestination> destinations;

  @override
  Widget build(BuildContext context) {
    final config = ProviderScope.containerOf(
      context,
      listen: false,
    ).read(appConfigProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.xl,
        AppSpacing.lg,
        AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('THE CURATOR', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 48),
          for (final destination in destinations) ...[
            _DrawerItem(destination: destination),
            const SizedBox(height: AppSpacing.md),
          ],
          const Spacer(),
          Divider(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.10),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.xl),
                child: Image.asset(
                  'assets/design/profile_avatar.jpg',
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Template Owner',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Text(
                      config.appName,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.more_vert_rounded,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: Text(
                  'BUILD PROTOCOL',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const Text('v1.2.0'),
            ],
          ),
        ],
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({required this.destination});

  final _ShellDestination destination;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = destination.isSelected
        ? theme.colorScheme.primary
        : theme.textTheme.bodyMedium?.color;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: destination.onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Ink(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          decoration: BoxDecoration(
            color: destination.isSelected
                ? theme.colorScheme.primary.withValues(alpha: 0.08)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Row(
            children: [
              Icon(
                destination.isSelected
                    ? destination.selectedIcon
                    : destination.icon,
                color: color,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  destination.label,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontSize: 18,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SidebarGlow extends StatelessWidget {
  const _SidebarGlow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColorTokens.brand.withValues(alpha: 0.05),
              AppColorTokens.accent.withValues(alpha: 0.04),
              AppColorTokens.brandSecondary.withValues(alpha: 0.05),
            ],
          ),
        ),
      ),
    );
  }
}

void _showDocumentationSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Documentation',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Use README.md for setup, flavors, code generation, analysis, and test commands.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: AppSpacing.lg),
              const AppBadge(
                label: 'flutter analyze',
                icon: Icons.terminal_rounded,
                tone: AppBadgeTone.primary,
              ),
              const SizedBox(height: AppSpacing.xs),
              const AppBadge(
                label: 'flutter test',
                icon: Icons.check_circle_outline_rounded,
                tone: AppBadgeTone.neutral,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppSectionCard(
                boxShadow: const [],
                child: Text(
                  'Flavor: ${ProviderScope.containerOf(context, listen: false).read(appConfigProvider).flavor.name}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
