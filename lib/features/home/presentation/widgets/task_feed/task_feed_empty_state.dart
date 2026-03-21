import 'package:flutter/material.dart';
import '../../../../../core/theme/design_tokens.dart';

class TaskFeedEmptyState extends StatelessWidget {
  const TaskFeedEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.s6),
        child: Container(
          padding: EdgeInsets.all(spacing.s6),
          decoration: BoxDecoration(
            color: tokens.surfaceDefault,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(
              color: tokens.borderDefault.withValues(alpha: 0.6),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.filter_alt_off_rounded,
                color: tokens.textTertiary,
                size: 28,
              ),
              SizedBox(height: spacing.s3),
              Text(
                'No tasks match these filters',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: spacing.s2),
              Text(
                'Try another combination or reset the filters.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
