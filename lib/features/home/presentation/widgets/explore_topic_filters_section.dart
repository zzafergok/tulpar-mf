import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import './explore_data.dart';
import './explore_filter_chip.dart';

/// A section displaying topic filter chips.
class ExploreTopicFiltersSection extends StatelessWidget {
  const ExploreTopicFiltersSection({
    required this.selectedTopicIndex,
    required this.onTopicSelected,
    super.key,
  });

  final int selectedTopicIndex;
  final ValueChanged<int> onTopicSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: spacing.s6),
        itemCount: ExploreData.topics.length,
        separatorBuilder: (context, index) => SizedBox(width: spacing.s2),
        itemBuilder: (context, index) {
          final topic = ExploreData.topics[index];
          return ExploreFilterChip(
            label: ExploreData.getTopicLabel(context, topic),
            isSelected: index == selectedTopicIndex,
            onTap: () => onTopicSelected(index),
          );
        },
      ),
    );
  }
}
