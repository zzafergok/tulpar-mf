import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:intl/intl.dart';

import 'package:flutter_template/core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/entities/sample_item.dart';

class SampleItemTile extends StatelessWidget {
  const SampleItemTile({required this.item, required this.index, super.key});

  final SampleItem item;
  final int index;

  @override
  Widget build(BuildContext context) {
    final isTest = kDebugMode && Platform.environment.containsKey('FLUTTER_TEST');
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
        final horizontal = constraints.maxWidth >= 720;
        final imageHeight = horizontal
            ? constraints.maxWidth * 0.35
            : constraints.maxWidth * 0.56;
        final image = ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                height: imageHeight,
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    Colors.black.withValues(alpha: 0.2),
                    BlendMode.darken,
                  ),
                  child: isTest
                      ? const Center(child: Icon(Icons.image_outlined))
                      : Image.asset(
                          imageAsset,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Center(
                            child: Icon(
                              Icons.image_outlined,
                              color: theme.dividerColor.withValues(alpha: 0.2),
                            ),
                          ),
                        ),
                ),
              ),
              // Glassmorphism Overlay for Status
              Positioned(
                top: AppSpacing.sm,
                right: AppSpacing.sm,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.1),
                        width: 0.5,
                      ),
                    ),
                    child: Text(
                      item.isEnabled
                          ? localizations.enabledLabel.toUpperCase()
                          : localizations.disabledLabel.toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );

        final copy = Padding(
          padding: EdgeInsets.only(
            top: horizontal ? 0 : AppSpacing.md,
            bottom: horizontal ? 0 : AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                formatter.format(item.updatedAt).toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  letterSpacing: 2,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.title,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.headlineLarge?.copyWith(
                  fontSize: 26,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                item.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                  height: 1.6,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                   Text(
                    localizations.sampleItemsActionPrimary,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 10),
                ],
              ),
            ],
          ),
        );

        if (horizontal) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: reverse
                ? [
                    Expanded(flex: 7, child: copy),
                    const SizedBox(width: AppSpacing.xl),
                    Expanded(flex: 10, child: image),
                  ]
                : [
                    Expanded(flex: 10, child: image),
                    const SizedBox(width: AppSpacing.xl),
                    Expanded(flex: 7, child: copy),
                  ],
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [image, copy],
        );
      },
    );
  }
}
