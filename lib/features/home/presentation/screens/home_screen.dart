import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router/app_route_data.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../widgets/home_placeholders.dart';

/// Simplified Home Screen.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppAppBar(
        title: Row(
          children: [
            const HomePlaceholderAvatar(label: 'Template User'),
            SizedBox(width: spacing.s3),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.homeGreeting,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                Text(
                  l10n.homeRoleLabel,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: tokens.textPrimary,
            ),
            onPressed: () => const NotificationsRouteData().push<void>(context),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: tokens.textPrimary),
            onPressed: () => const SettingsRouteData().push<void>(context),
          ),
          SizedBox(width: spacing.s2),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(spacing.s10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.auto_awesome_rounded,
                size: 80,
                color: tokens.accentPrimary,
              ),
              SizedBox(height: spacing.s6),
              Text(
                'Welcome to Flutter Template',
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1,
                ),
              ),
              SizedBox(height: spacing.s4),
              Text(
                'This is your simplified production-grade starting point. Use the Explorer to see available components.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              SizedBox(height: spacing.s10),
              AppButton.primary(
                onPressed: () => const ComponentExplorerRouteData().go(context),
                child: const Text('View Components'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
