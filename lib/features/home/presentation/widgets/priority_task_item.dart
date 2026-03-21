import 'package:flutter/material.dart';
import '../../../../app/router/app_route_data.dart';
import '../../../../core/theme/design_tokens.dart';

/// A list item displaying a priority task in the home screen.
class PriorityTaskItem extends StatelessWidget {
  const PriorityTaskItem({
    super.key,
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
      onTap: () => const DetailRouteData(taskId: '1').push<void>(context),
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
                  const SizedBox(height: 2),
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
