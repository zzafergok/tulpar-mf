import 'package:flutter/material.dart';
import '../../core/theme/app_color_tokens.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';

class BentoCard extends StatelessWidget {
  const BentoCard({
    required this.child,
    super.key,
    this.title,
    this.subtitle,
    this.onTap,
    this.padding,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.backgroundColor,
    this.showBorder = true,
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final CrossAxisAlignment crossAxisAlignment;
  final Color? backgroundColor;
  final bool showBorder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color:
            backgroundColor ??
            (isDark ? AppColorTokens.darkSurface : Colors.white),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: showBorder
            ? Border.all(
                color: isDark
                    ? AppColorTokens.darkBorder
                    : AppColorTokens.lightBorder.withValues(alpha: 0.5),
              )
            : null,
        boxShadow: isDark ? null : AppShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: padding ?? const EdgeInsets.all(20),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final hasBoundedHeight = constraints.maxHeight.isFinite;

                return Column(
                  mainAxisSize: hasBoundedHeight
                      ? MainAxisSize.max
                      : MainAxisSize.min,
                  crossAxisAlignment: crossAxisAlignment,
                  children: [
                    if (title != null || subtitle != null) ...[
                      if (title != null)
                        Text(
                          title!,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.5,
                          ),
                        ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 4),
                        Text(subtitle!, style: theme.textTheme.bodySmall),
                      ],
                      const SizedBox(height: 16),
                    ],
                    if (hasBoundedHeight) Expanded(child: child) else child,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
