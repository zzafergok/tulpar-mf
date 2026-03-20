import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Etiket, sayısal bildirim ve dot durumlarını aynı yüzeyde sunar.
///
/// Liste ögeleri, app bar aksiyonları, state kartları ve navigation badge
/// senaryolarında kullanılması hedeflenir.
enum AppBadgeTone { neutral, primary, accent, success, warning, danger }

enum AppBadgeVariant { label, count, dot }

class AppBadge extends StatelessWidget {
  const AppBadge({
    required this.label,
    super.key,
    this.icon,
    this.tone = AppBadgeTone.neutral,
    this.variant = AppBadgeVariant.label,
    this.count,
  });

  const AppBadge.count({
    required int this.count,
    super.key,
    this.label = '',
    this.icon,
    this.tone = AppBadgeTone.primary,
  }) : variant = AppBadgeVariant.count;

  const AppBadge.dot({
    super.key,
    this.label = '',
    this.icon,
    this.tone = AppBadgeTone.primary,
  })  : variant = AppBadgeVariant.dot,
        count = null;

  final String label;
  final IconData? icon;
  final AppBadgeTone tone;
  final AppBadgeVariant variant;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final toneColor = switch (tone) {
      AppBadgeTone.primary => colors.accentPrimary,
      AppBadgeTone.accent => colors.accentTertiary,
      AppBadgeTone.success => colors.semanticSuccess,
      AppBadgeTone.warning => colors.semanticWarning,
      AppBadgeTone.danger => colors.semanticError,
      AppBadgeTone.neutral => colors.badgeNeutral,
    };

    if (variant == AppBadgeVariant.dot) {
      return Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(
          color: toneColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: colors.bgSecondary,
            width: 2,
          ),
        ),
      );
    }

    final background = variant == AppBadgeVariant.count
        ? toneColor
        : toneColor.withValues(alpha: 0.14);
    final foreground = variant == AppBadgeVariant.count
        ? colors.textOnAccent
        : toneColor;
    final text = variant == AppBadgeVariant.count
        ? '${count ?? 0}'
        : label.toUpperCase();

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: toneColor.withValues(alpha: 0.18)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: variant == AppBadgeVariant.count
              ? AppSpacing.xs
              : AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null && variant == AppBadgeVariant.label) ...[
              Icon(icon, size: 14, color: foreground),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w700,
                letterSpacing: variant == AppBadgeVariant.count ? 0 : 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
