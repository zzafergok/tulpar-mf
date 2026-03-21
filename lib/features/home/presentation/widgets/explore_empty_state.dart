import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';

/// A widget shown when there are no items to display in the explore screen.
class ExploreEmptyState extends StatelessWidget {
  const ExploreEmptyState({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: EdgeInsets.all(spacing.s6),
      decoration: BoxDecoration(
        color: tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        border: Border.all(color: tokens.borderDefault),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.filter_alt_off_rounded,
            color: tokens.textTertiary,
            size: 28,
          ),
          SizedBox(height: spacing.s3),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: spacing.s2),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
