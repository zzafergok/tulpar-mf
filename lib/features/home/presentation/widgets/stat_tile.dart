import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';

/// A tile displaying a statistic in the home screen.
class StatTile extends StatelessWidget {
  const StatTile({
    required this.label,
    required this.value,
    required this.color,
    super.key,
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
