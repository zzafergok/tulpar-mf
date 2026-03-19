import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../shared/widgets/navigation/starkon_app_bar.dart';
import '../../../../shared/widgets/modals/add_task_modal.dart';

class TaskFeedScreen extends StatelessWidget {
  const TaskFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: StarkonAppBar(
        title: Text(
          'Daily Goals',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list_rounded, color: tokens.accentPrimary),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.notifications_none_rounded, color: tokens.accentPrimary),
            onPressed: () => context.push(RoutePaths.notifications),
          ),
        ],
      ),
      body: Column(
        children: [
          // Horizontal Filter Chips
          _FilterSection(),
          
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(spacing.s6, 0, spacing.s6, 120),
              children: [
                _TaskItem(
                  title: 'Finalize UI Mockups',
                  subtitle: 'Design System',
                  time: '10:00 AM',
                  icon: Icons.auto_awesome_rounded,
                  iconColor: tokens.accentPrimary,
                ),
                SizedBox(height: spacing.s3),
                _TaskItem(
                  title: 'Analytics Review',
                  subtitle: 'Q3 Growth Strategy',
                  time: '11:30 AM',
                  icon: Icons.analytics_rounded,
                  iconColor: tokens.accentSecondary,
                ),
                SizedBox(height: spacing.s3),
                _SwipeableTaskItem(
                  title: 'Core Engine Logic',
                  subtitle: 'Backend Architecture',
                  time: '01:15 PM',
                  icon: Icons.code_rounded,
                  iconColor: tokens.accentTertiary,
                ),
                SizedBox(height: spacing.s3),
                _TaskItem(
                  title: 'Icon Set Refresh',
                  subtitle: 'Visual Identity',
                  time: '02:00 PM',
                  icon: Icons.brush_rounded,
                  iconColor: tokens.accentPrimary,
                ),
                SizedBox(height: spacing.s3),
                _TaskItem(
                  title: 'Sync with Engineers',
                  subtitle: 'Handover Session',
                  time: '04:30 PM',
                  icon: Icons.groups_rounded,
                  iconColor: tokens.accentSecondary,
                ),
                SizedBox(height: spacing.s3),
                _TaskItem(
                  title: 'Review Components',
                  subtitle: 'Documentation',
                  time: 'Done',
                  icon: Icons.check_circle_rounded,
                  iconColor: tokens.textTertiary,
                  isCompleted: true,
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => AddTaskModal.show(context),
        backgroundColor: tokens.accentPrimary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(spacing.radiusXl)),
        child: Icon(Icons.add_rounded, color: tokens.bgPrimary, size: 32),
      ),
    );
  }
}

class _FilterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;
    return Container(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: spacing.s6, vertical: spacing.s3),
        children: [
          _FilterChip(label: 'All Tasks', isSelected: true),
          SizedBox(width: spacing.s2),
          _FilterChip(label: 'In Progress', isSelected: false),
          SizedBox(width: spacing.s2),
          _FilterChip(label: 'Completed', isSelected: false),
          SizedBox(width: spacing.s2),
          _FilterChip(label: 'High Priority', isSelected: false),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.isSelected});
  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.s5, vertical: spacing.s2),
      decoration: BoxDecoration(
        color: isSelected ? tokens.accentPrimary.withValues(alpha: 0.1) : tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        border: Border.all(
          color: isSelected ? tokens.accentPrimary : tokens.borderDefault,
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected ? tokens.accentPrimary : tokens.textSecondary,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _TaskItem extends StatelessWidget {
  const _TaskItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconColor,
    this.isCompleted = false,
  });

  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconColor;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return GestureDetector(
      onTap: () => context.push(RoutePaths.detail),
      child: Container(
        height: 72,
        padding: EdgeInsets.symmetric(horizontal: spacing.s4),
        decoration: BoxDecoration(
          color: tokens.surfaceDefault,
          borderRadius: BorderRadius.circular(spacing.radiusXl),
          border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isCompleted 
                  ? tokens.textTertiary.withValues(alpha: 0.1)
                  : iconColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon, 
                color: isCompleted ? tokens.textTertiary : iconColor, 
                size: 20,
              ),
            ),
            SizedBox(width: spacing.s4),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: isCompleted ? tokens.textTertiary : tokens.textPrimary,
                      decoration: isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: tokens.textTertiary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              time,
              style: theme.textTheme.labelSmall?.copyWith(
                color: isCompleted ? tokens.accentSecondary : tokens.textTertiary,
                fontFamily: 'Geist Mono',
                fontWeight: FontWeight.w600,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeableTaskItem extends StatelessWidget {
  const _SwipeableTaskItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Dismissible(
      key: Key(title),
      direction: DismissDirection.endToStart,
      background: Container(
        decoration: BoxDecoration(
          color: tokens.semanticError.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(spacing.radiusXl),
        ),
        padding: EdgeInsets.only(right: spacing.s6),
        alignment: Alignment.centerRight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.delete_rounded, color: tokens.semanticError, size: 24),
            SizedBox(height: 4),
            Text(
              'DELETE',
              style: theme.textTheme.labelSmall?.copyWith(
                color: tokens.semanticError,
                fontWeight: FontWeight.w900,
                fontSize: 8,
              ),
            ),
          ],
        ),
      ),
      child: _TaskItem(
        title: title,
        subtitle: subtitle,
        time: time,
        icon: icon,
        iconColor: iconColor,
      ),
    );
  }
}
