import 'package:flutter/material.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../../../../l10n/gen/app_localizations.dart';
import '../../domain/entities/activity_item.dart';
import './activity_card.dart';
import './activity_card_skeleton.dart';
import './section_header.dart';

/// A section displaying recent activity.
class RecentActivitySection extends StatelessWidget {
  const RecentActivitySection({
    required this.activityState,
    required this.resolveIcon,
    required this.accentForIndex,
    super.key,
  });

  final AsyncViewState<List<ActivityItem>> activityState;
  final IconData Function(String) resolveIcon;
  final Color Function(int) accentForIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: l10n.homeRecentActivityTitle),
        SizedBox(height: spacing.s4),
        AsyncViewStateBuilder<List<ActivityItem>>(
          state: activityState,
          loadingBuilder: (_) => SizedBox(
            height: 160,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              children: [
                ActivityCardSkeleton(spacing: spacing),
                SizedBox(width: spacing.s4),
                ActivityCardSkeleton(spacing: spacing),
                SizedBox(width: spacing.s4),
                ActivityCardSkeleton(spacing: spacing),
              ],
            ),
          ),
          emptyBuilder: (_) => const SizedBox.shrink(),
          errorBuilder: (_, __) => const SizedBox.shrink(),
          dataBuilder: (items) => SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: spacing.s6),
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(width: spacing.s4),
              itemBuilder: (context, index) {
                final item = items[index];
                final accent = accentForIndex(index);
                return ActivityCard(
                  icon: resolveIcon(item.iconKey),
                  iconColor: accent,
                  title: item.title,
                  subtitle: item.subtitle,
                  time: item.timeAgo,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
