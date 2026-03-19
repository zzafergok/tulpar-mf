import 'package:flutter/material.dart';
import '../../core/theme/design_tokens.dart';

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
    this.width,
  });

  final Widget child;
  final String? title;
  final String? subtitle;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final CrossAxisAlignment crossAxisAlignment;
  final Color? backgroundColor;
  final bool showBorder;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: backgroundColor ?? tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        border: showBorder
            ? Border.all(
                color: tokens.borderStrong,
                width: 1.0,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            offset: const Offset(0, 8),
            blurRadius: 30,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Subtle top highlight for premium feel
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 1,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.0),
                    Colors.white.withValues(alpha: 0.07),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              child: Padding(
                padding: padding ?? EdgeInsets.all(spacing.s5),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final hasBoundedHeight = constraints.maxHeight.isFinite;

                    return Column(
                      mainAxisSize: hasBoundedHeight ? MainAxisSize.max : MainAxisSize.min,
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
                            SizedBox(height: spacing.s1),
                            Text(
                              subtitle!,
                              style: theme.textTheme.labelSmall,
                            ),
                          ],
                          SizedBox(height: spacing.s4),
                        ],
                        if (hasBoundedHeight) Expanded(child: child) else child,
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
