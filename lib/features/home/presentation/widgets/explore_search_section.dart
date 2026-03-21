import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../l10n/gen/app_localizations.dart';

/// A search section for the explore screen.
class ExploreSearchSection extends StatelessWidget {
  const ExploreSearchSection({
    required this.onSearchChanged,
    super.key,
  });

  final ValueChanged<String> onSearchChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.all(spacing.s6),
      child: Container(
        height: 52,
        padding: EdgeInsets.symmetric(horizontal: spacing.s4),
        decoration: BoxDecoration(
          color: tokens.surfaceDefault,
          borderRadius: BorderRadius.circular(spacing.radiusFull),
          border: Border.all(
            color: tokens.borderDefault.withValues(alpha: 0.6),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded, color: tokens.textTertiary),
            SizedBox(width: spacing.s3),
            Expanded(
              child: TextField(
                onChanged: onSearchChanged,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.textPrimary,
                ),
                decoration: InputDecoration(
                  hintText: l10n.exploreSearchHint,
                  hintStyle: theme.textTheme.bodyMedium?.copyWith(
                    color: tokens.textSecondary,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
