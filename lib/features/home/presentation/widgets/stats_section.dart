import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../l10n/gen/app_localizations.dart';
import './section_header.dart';
import './stat_tile.dart';

/// A section displaying statistical tiles.
class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: l10n.homeStatsTitle),
        SizedBox(height: spacing.s4),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing.s6),
          child: Row(
            children: [
              StatTile(
                label: l10n.homeStatCompleted,
                value: '42',
                color: tokens.accentSecondary,
              ),
              SizedBox(width: spacing.s4),
              StatTile(
                label: l10n.homeStatActive,
                value: '8',
                color: tokens.accentPrimary,
              ),
              SizedBox(width: spacing.s4),
              StatTile(
                label: l10n.homeStatScore,
                value: '98',
                color: tokens.accentTertiary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
