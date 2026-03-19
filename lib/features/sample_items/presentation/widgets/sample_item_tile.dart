import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/app_badge.dart';
import '../../domain/entities/sample_item.dart';

class SampleItemTile extends StatelessWidget {
  const SampleItemTile({required this.item, required this.index, super.key});

  final SampleItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final formatter = DateFormat.yMMMd(
      Localizations.localeOf(context).languageCode,
    );
    final theme = Theme.of(context);
    final reverse = index.isOdd;
    final imageAsset = index.isEven
        ? 'assets/design/sample_item_one.jpg'
        : 'assets/design/sample_item_two.jpg';

    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = constraints.maxWidth >= 860;
        final image = Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                AspectRatio(
                  aspectRatio: 4 / 5,
                  child: ColorFiltered(
                    colorFilter: const ColorFilter.matrix([
                      0.2126,
                      0.7152,
                      0.0722,
                      0,
                      0,
                      0.2126,
                      0.7152,
                      0.0722,
                      0,
                      0,
                      0.2126,
                      0.7152,
                      0.0722,
                      0,
                      0,
                      0,
                      0,
                      0,
                      1,
                      0,
                    ]),
                    child: Image.asset(imageAsset, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: AppSpacing.md,
                  right: AppSpacing.md,
                  child: AppBadge(
                    label: item.isEnabled
                        ? localizations.sampleItemsActionPrimary
                        : localizations.sampleItemsActionSecondary,
                    tone: AppBadgeTone.neutral,
                  ),
                ),
              ],
            ),
          ),
        );

        final copy = Expanded(
          flex: 7,
          child: Padding(
            padding: EdgeInsets.only(
              left: horizontal && !reverse ? AppSpacing.xl : 0,
              right: horizontal && reverse ? AppSpacing.xl : 0,
              top: horizontal ? 0 : AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment: reverse
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  alignment: reverse ? WrapAlignment.end : WrapAlignment.start,
                  children: [
                    AppBadge(
                      label: item.isEnabled
                          ? localizations.enabledLabel
                          : localizations.disabledLabel,
                      tone: item.isEnabled
                          ? AppBadgeTone.primary
                          : AppBadgeTone.neutral,
                    ),
                    Text(
                      formatter.format(item.updatedAt),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  item.title,
                  textAlign: reverse ? TextAlign.right : TextAlign.left,
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Text(
                    item.summary,
                    textAlign: reverse ? TextAlign.right : TextAlign.left,
                    style: theme.textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                TextButton.icon(
                  onPressed: () {},
                  iconAlignment: reverse
                      ? IconAlignment.end
                      : IconAlignment.start,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: Text(
                    reverse
                        ? localizations.sampleItemsActionSecondary
                        : localizations.sampleItemsActionPrimary,
                  ),
                ),
              ],
            ),
          ),
        );

        if (horizontal) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: reverse ? [copy, image] : [image, copy],
          );
        }

        return Column(
          crossAxisAlignment: reverse
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [image, copy],
        );
      },
    );
  }
}
