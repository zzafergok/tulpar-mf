import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router/app_route_data.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../providers/home_providers.dart';
import '../widgets/home_placeholders.dart';
import '../widgets/priority_tasks_section.dart';
import '../widgets/quick_actions_section.dart';
import '../widgets/recent_activity_section.dart';
import '../widgets/stats_section.dart';
import '../widgets/weekly_review_hero.dart';

// Icon registry: keeps the domain entity free of Flutter imports.
const Map<String, IconData> _iconRegistry = {
  'auto_awesome': Icons.auto_awesome,
  'layers': Icons.layers_rounded,
  'storage': Icons.storage_rounded,
};

IconData _resolveIcon(String key) =>
    _iconRegistry[key] ?? Icons.circle_outlined;

/// Home showcase screen.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    final activityState = ref.watch(recentActivityViewStateProvider);
    final tasksState = ref.watch(priorityTasksViewStateProvider);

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
            icon: Badge(
              backgroundColor: tokens.accentTertiary,
              child: Icon(
                Icons.notifications_none_rounded,
                color: tokens.textPrimary,
              ),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: spacing.s6),
            const WeeklyReviewHero(),
            SizedBox(height: spacing.s10),
            RecentActivitySection(
              activityState: activityState,
              resolveIcon: _resolveIcon,
              accentForIndex: (index) => _accentForIndex(tokens, index),
            ),
            SizedBox(height: spacing.s10),
            const QuickActionsSection(),
            SizedBox(height: spacing.s4),
            const StatsSection(),
            SizedBox(height: spacing.s10),
            PriorityTasksSection(
              tasksState: tasksState,
              accentForIndex: (index) => _accentForIndex(tokens, index),
            ),
          ],
        ),
      ),
    );
  }
}

/// Returns an accent color cycling through the design token palette by index.
Color _accentForIndex(AppColors tokens, int index) {
  final palette = <Color>[
    tokens.accentSecondary,
    tokens.accentPrimary,
    tokens.accentTertiary,
    tokens.semanticInfo,
  ];
  return palette[index % palette.length];
}
