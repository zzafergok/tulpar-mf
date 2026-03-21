import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../../../shared/widgets/modals/add_task_modal.dart';
import '../widgets/home_placeholders.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the sample_items feature pattern:
/// provider → use case → repository → data source.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final sectionGap = spacing.s10;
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
            icon: Badge(
              backgroundColor: tokens.accentTertiary,
              child: Icon(
                Icons.notifications_none_rounded,
                color: tokens.textPrimary,
              ),
            ),
            onPressed: () => context.push(RoutePaths.notifications),
          ),
          IconButton(
            icon: Icon(Icons.settings_outlined, color: tokens.textPrimary),
            onPressed: () => context.push(RoutePaths.settings),
          ),
          SizedBox(width: spacing.s2),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          bottom: 120,
        ), // Space for minimal bottom nav
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: spacing.s6),
            // Hero Section: Weekly Review
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(spacing.radius2xl),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      tokens.accentPrimary,
                      tokens.accentPrimary.withValues(alpha: 0.8),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      bottom: -30,
                      child: Icon(
                        Icons.auto_awesome,
                        size: 180,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(spacing.s8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            l10n.homeWeeklyReviewTitle,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -1,
                            ),
                          ),
                          SizedBox(height: spacing.s1),
                          Text(
                            l10n.homeWeeklyReviewSubtitle,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: spacing.s4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(
                                spacing.radiusFull,
                              ),
                            ),
                            child: Text(
                              l10n.homeWeeklyReviewStat,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                                fontSize: 9,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: sectionGap),

            // Recent Activity Section
            _SectionHeader(title: l10n.homeRecentActivityTitle),
            SizedBox(height: spacing.s4),
            SizedBox(
              height: 160,
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: spacing.s6),
                scrollDirection: Axis.horizontal,
                children: [
                  _ActivityCard(
                    icon: Icons.auto_awesome,
                    iconColor: tokens.accentSecondary,
                    title: l10n.homeActivityOneTitle,
                    subtitle: l10n.homeActivityOneSubtitle,
                    time: l10n.homeActivityOneTime,
                  ),
                  SizedBox(width: spacing.s4),
                  _ActivityCard(
                    icon: Icons.layers_rounded,
                    iconColor: tokens.accentPrimary,
                    title: l10n.homeActivityTwoTitle,
                    subtitle: l10n.homeActivityTwoSubtitle,
                    time: l10n.homeActivityTwoTime,
                  ),
                  SizedBox(width: spacing.s4),
                  _ActivityCard(
                    icon: Icons.storage_rounded,
                    iconColor: tokens.accentTertiary,
                    title: l10n.homeActivityThreeTitle,
                    subtitle: l10n.homeActivityThreeSubtitle,
                    time: l10n.homeActivityThreeTime,
                  ),
                ],
              ),
            ),

            SizedBox(height: sectionGap),

            // Quick Actions Section
            _SectionHeader(title: l10n.homeQuickActionsTitle),
            SizedBox(height: sectionGap),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth = (constraints.maxWidth - spacing.s4) / 2;

                  return Wrap(
                    spacing: spacing.s4,
                    runSpacing: spacing.s3,
                    children: [
                      SizedBox(
                        width: itemWidth,
                        child: _QuickActionTile(
                          icon: Icons.add_rounded,
                          label: l10n.homeQuickActionAddTask,
                          color: tokens.accentPrimary,
                          onTap: () => AddTaskModal.show(context),
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _QuickActionTile(
                          icon: Icons.calendar_today_rounded,
                          label: l10n.homeQuickActionCalendar,
                          color: tokens.accentSecondary,
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _QuickActionTile(
                          icon: Icons.center_focus_strong_rounded,
                          label: l10n.homeQuickActionFocus,
                          color: tokens.accentTertiary,
                        ),
                      ),
                      SizedBox(
                        width: itemWidth,
                        child: _QuickActionTile(
                          icon: Icons.analytics_rounded,
                          label: l10n.homeQuickActionAnalytics,
                          color: Colors.indigoAccent,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            SizedBox(height: spacing.s4),

            // Your Stats Section
            _SectionHeader(title: l10n.homeStatsTitle),
            SizedBox(height: spacing.s4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: Row(
                children: [
                  _StatTile(
                    label: l10n.homeStatCompleted,
                    value: '42',
                    color: tokens.accentSecondary,
                  ),
                  SizedBox(width: spacing.s4),
                  _StatTile(
                    label: l10n.homeStatActive,
                    value: '8',
                    color: tokens.accentPrimary,
                  ),
                  SizedBox(width: spacing.s4),
                  _StatTile(
                    label: l10n.homeStatScore,
                    value: '98',
                    color: tokens.accentTertiary,
                  ),
                ],
              ),
            ),

            SizedBox(height: sectionGap),

            // Priority Tasks Section
            _SectionHeader(title: l10n.homePriorityTasksTitle),
            SizedBox(height: spacing.s4),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              child: Column(
                children: [
                  _PriorityTaskItem(
                    title: l10n.homePriorityTaskOneTitle,
                    project: l10n.homePriorityTaskOneProject,
                    time: '09:00 AM',
                    color: tokens.accentSecondary,
                    isFirst: true,
                  ),
                  _PriorityTaskItem(
                    title: l10n.homePriorityTaskTwoTitle,
                    project: l10n.homePriorityTaskTwoProject,
                    time: '11:30 AM',
                    color: tokens.accentPrimary,
                  ),
                  _PriorityTaskItem(
                    title: l10n.homePriorityTaskThreeTitle,
                    project: l10n.homePriorityTaskThreeProject,
                    time: '02:00 PM',
                    color: tokens.accentTertiary,
                  ),
                  _PriorityTaskItem(
                    title: l10n.homePriorityTaskFourTitle,
                    project: l10n.homePriorityTaskFourProject,
                    time: '04:30 PM',
                    color: tokens.textTertiary.withValues(alpha: 0.3),
                    isLast: true,
                    isDimmed: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: theme.spacing.s6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          Text(
            l10n.homeViewAll,
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.accentPrimary,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return AppCard(
      width: 280,
      padding: EdgeInsets.all(spacing.s5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(spacing.radiusLg),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              Text(
                time,
                style: theme.textTheme.labelSmall?.copyWith(
                  fontFamily: 'Geist Mono',
                  color: tokens.textTertiary,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: tokens.textPrimary,
            ),
          ),
          SizedBox(height: spacing.s1),
          Text(
            subtitle,
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textSecondary,
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.s4,
        vertical: spacing.s3,
      ),
      onTap: onTap ?? () {},
      backgroundColor: tokens.surfaceRaised.withValues(alpha: 0.72),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(spacing.radiusLg),
              border: Border.all(color: color.withValues(alpha: 0.12)),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: spacing.s3),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: tokens.textPrimary,
                letterSpacing: -0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Expanded(
      child: Container(
        padding: EdgeInsets.all(spacing.s4),
        decoration: BoxDecoration(
          color: tokens.surfaceDefault,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          border: Border.all(color: tokens.borderDefault),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
                color: tokens.textTertiary,
              ),
            ),
            SizedBox(height: spacing.s2),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
                fontFamily: 'Geist Mono',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PriorityTaskItem extends StatelessWidget {
  const _PriorityTaskItem({
    required this.title,
    required this.project,
    required this.time,
    required this.color,
    this.isFirst = false,
    this.isLast = false,
    this.isDimmed = false,
  });

  final String title;
  final String project;
  final String time;
  final Color color;
  final bool isFirst;
  final bool isLast;
  final bool isDimmed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return GestureDetector(
      onTap: () => context.push(RoutePaths.detail),
      child: Container(
        padding: EdgeInsets.all(spacing.s5),
        decoration: BoxDecoration(
          color: tokens.surfaceDefault,
          borderRadius: BorderRadius.vertical(
            top: isFirst ? Radius.circular(spacing.radius2xl) : Radius.zero,
            bottom: isLast ? Radius.circular(spacing.radius2xl) : Radius.zero,
          ),
          border: Border(
            bottom: isLast
                ? BorderSide.none
                : BorderSide(color: tokens.borderDefault),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.4),
                    blurRadius: 10,
                  ),
                ],
              ),
            ),
            SizedBox(width: spacing.s4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isDimmed
                          ? tokens.textTertiary
                          : tokens.textPrimary,
                      decoration: isDimmed ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '$project • $time',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: tokens.textTertiary,
                      fontFamily: 'Geist Mono',
                      fontSize: 9,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.more_vert_rounded, color: tokens.textTertiary, size: 18),
          ],
        ),
      ),
    );
  }
}
