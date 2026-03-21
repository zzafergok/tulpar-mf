import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';

/// A skeleton placeholder for the ActivityCard.
class ActivityCardSkeleton extends StatelessWidget {
  const ActivityCardSkeleton({super.key, required this.spacing});

  final AppSpacingTheme spacing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shimmer = theme.dividerColor.withValues(alpha: 0.15);

    return Container(
      width: 280,
      padding: EdgeInsets.all(spacing.s5),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: shimmer,
                  borderRadius: BorderRadius.circular(spacing.radiusLg),
                ),
              ),
              Container(
                width: 40,
                height: 10,
                decoration: BoxDecoration(
                  color: shimmer,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            height: 14,
            width: 160,
            decoration: BoxDecoration(
              color: shimmer,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          SizedBox(height: spacing.s1),
          Container(
            height: 10,
            width: 200,
            decoration: BoxDecoration(
              color: shimmer,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
        ],
      ),
    );
  }
}
