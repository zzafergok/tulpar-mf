import 'package:flutter/material.dart';
import '../../../../app/router/app_route_data.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../l10n/gen/app_localizations.dart';
import './explore_item.dart';
import './home_placeholders.dart';

/// A card displaying an explore item.
class ExploreCard extends StatelessWidget {
  const ExploreCard({
    super.key,
    required this.item,
  });

  final ExploreItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: () => const DetailRouteData(taskId: '1').push<void>(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Positioned.fill(
                  child: HomePlaceholderMedia(
                    seed: item.imageSeed,
                    icon: Icons.auto_awesome_rounded,
                    borderRadius: BorderRadius.circular(spacing.radiusXl),
                  ),
                ),
                if (item.isLive)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(spacing.radiusSm),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: tokens.accentSecondary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: tokens.accentSecondary.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n.exploreLiveBadge,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Geist Mono',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: spacing.s3),
          SizedBox(
            height: 62,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: spacing.s1),
                Text(
                  item.meta.toUpperCase(),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.textSecondary,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
