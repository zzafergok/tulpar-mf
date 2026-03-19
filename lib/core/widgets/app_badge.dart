import 'package:flutter/material.dart';

import '../theme/app_color_tokens.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';

enum AppBadgeTone { neutral, primary, accent, success, warning, danger }

class AppBadge extends StatelessWidget {
  const AppBadge({
    required this.label,
    super.key,
    this.icon,
    this.tone = AppBadgeTone.neutral,
  });

  final String label;
  final IconData? icon;
  final AppBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final brightness = theme.brightness;
    final toneColor = switch (tone) {
      AppBadgeTone.primary => AppColorTokens.brand,
      AppBadgeTone.accent => AppColorTokens.accent,
      AppBadgeTone.success => AppColorTokens.success,
      AppBadgeTone.warning => AppColorTokens.warning,
      AppBadgeTone.danger => AppColorTokens.danger,
      AppBadgeTone.neutral =>
        brightness == Brightness.dark
            ? AppColorTokens.darkInkMuted
            : AppColorTokens.inkMuted,
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: toneColor.withValues(
          alpha: brightness == Brightness.dark ? 0.18 : 0.12,
        ),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: toneColor.withValues(alpha: 0.16)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: toneColor),
              const SizedBox(width: AppSpacing.xs),
            ],
            Text(
              label.toUpperCase(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: toneColor,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
