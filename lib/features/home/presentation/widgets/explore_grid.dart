import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../l10n/gen/app_localizations.dart';
import './explore_card.dart';
import './explore_empty_state.dart';
import './explore_item.dart';

/// A grid displaying explore items.
class ExploreGrid extends StatelessWidget {
  const ExploreGrid({
    required this.items,
    required this.searchQuery,
    required this.onClearFilters,
    super.key,
  });

  final List<ExploreItem> items;
  final String searchQuery;
  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    if (items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Padding(
          padding: EdgeInsets.all(spacing.s6),
          child: ExploreEmptyState(
            title: l10n.exploreEmptyTitle,
            subtitle: l10n.exploreEmptySubtitle,
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.all(spacing.s6),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: spacing.s4,
          crossAxisSpacing: spacing.s4,
          childAspectRatio: 0.68,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return ExploreCard(item: items[index]);
          },
          childCount: items.length,
        ),
      ),
    );
  }
}
