import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';

class HomePlaceholderMedia extends StatelessWidget {
  const HomePlaceholderMedia({
    required this.seed,
    super.key,
    this.icon = Icons.image_outlined,
    this.label,
    this.borderRadius,
  });

  final String seed;
  final IconData icon;
  final String? label;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final accent = _resolveAccent(tokens, seed);
    final radius =
        borderRadius ?? BorderRadius.circular(theme.spacing.radiusXl);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accent.withValues(alpha: 0.26),
            tokens.surfaceDefault,
            tokens.bgTertiary,
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -18,
            bottom: -22,
            child: Icon(icon, size: 96, color: accent.withValues(alpha: 0.18)),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: label == null
                  ? Icon(icon, color: accent, size: 26)
                  : Text(
                      label!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: tokens.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomePlaceholderAvatar extends StatelessWidget {
  const HomePlaceholderAvatar({
    required this.label,
    super.key,
    this.size = 40,
    this.showOnlineIndicator = false,
  });

  final String label;
  final double size;
  final bool showOnlineIndicator;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final accent = _resolveAccent(tokens, label);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accent.withValues(alpha: 0.14),
            border: Border.all(color: tokens.borderStrong),
          ),
          alignment: Alignment.center,
          child: Text(
            _initials(label),
            style: theme.textTheme.labelMedium?.copyWith(
              color: accent,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        if (showOnlineIndicator)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.24,
              height: size * 0.24,
              decoration: BoxDecoration(
                color: tokens.semanticSuccess,
                shape: BoxShape.circle,
                border: Border.all(color: tokens.bgPrimary, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}

Color _resolveAccent(AppColors tokens, String seed) {
  final palette = <Color>[
    tokens.accentPrimary,
    tokens.accentSecondary,
    tokens.accentTertiary,
    tokens.semanticInfo,
  ];

  return palette[seed.hashCode.abs() % palette.length];
}

String _initials(String label) {
  final parts = label
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => part.isNotEmpty)
      .toList(growable: false);

  if (parts.isEmpty) return '?';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first.substring(0, 1)}${parts.last.substring(0, 1)}'
      .toUpperCase();
}
