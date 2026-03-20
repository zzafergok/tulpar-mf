import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Uygulamadaki yüzey kartlarını ortak geometri ve etkileşim davranışıyla sunar.
///
/// Standard, media ve stat varyantlarını destekler. Dashboard benzeri yüzeyler,
/// liste kartları, detail özetleri ve quick action alanlarında kullanılır.
enum AppCardVariant { standard, media, stat }

class AppCard extends StatefulWidget {
  const AppCard({
    required this.child,
    super.key,
    this.variant = AppCardVariant.standard,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.border,
    this.width,
    this.height,
    this.title,
    this.subtitle,
    this.crossAxisAlignment = CrossAxisAlignment.start,
    this.showTopHighlight = false,
    this.expandChild = false,
  });

  final Widget child;
  final AppCardVariant variant;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final BoxBorder? border;
  final double? width;
  final double? height;
  final String? title;
  final String? subtitle;
  final CrossAxisAlignment crossAxisAlignment;
  final bool showTopHighlight;
  final bool expandChild;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final body = _buildBody(theme, colors, spacing);

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onTap == null) return;
        setState(() => _isPressed = true);
        HapticFeedback.lightImpact();
      },
      onTapUp: (_) {
        if (widget.onTap == null) return;
        setState(() => _isPressed = false);
      },
      onTapCancel: () {
        if (widget.onTap == null) return;
        setState(() => _isPressed = false);
      },
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        width: widget.width,
        height: widget.height,
        transform: _isPressed
            ? Matrix4.diagonal3Values(0.99, 0.99, 1)
            : Matrix4.identity(),
        transformAlignment: Alignment.center,
        decoration: BoxDecoration(
          color: widget.backgroundColor ??
              (_isPressed ? colors.surfaceRaised : colors.surfaceDefault),
          borderRadius: _borderRadius(spacing),
          border: widget.border ??
              Border.all(
                color: widget.variant == AppCardVariant.standard
                    ? colors.borderDefault
                    : colors.borderStrong.withValues(alpha: 0.5),
              ),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(
                alpha: widget.variant == AppCardVariant.media ? 0.18 : 0.12,
              ),
              offset: const Offset(0, 8),
              blurRadius: widget.variant == AppCardVariant.media ? 18 : 30,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: _borderRadius(spacing),
          child: body,
        ),
      ),
    );
  }

  Widget _buildBody(
    ThemeData theme,
    AppColors colors,
    AppSpacingTheme spacing,
  ) {
    final content = Padding(
      padding: widget.padding ??
          (widget.variant == AppCardVariant.stat
              ? EdgeInsets.zero
              : EdgeInsets.all(spacing.s4)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final canExpand =
              widget.expandChild || constraints.maxHeight.isFinite;
          return Column(
            crossAxisAlignment: widget.crossAxisAlignment,
            mainAxisSize: canExpand ? MainAxisSize.max : MainAxisSize.min,
            children: [
              if (widget.title != null || widget.subtitle != null) ...[
                if (widget.title != null)
                  Text(
                    widget.title!,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                if (widget.subtitle != null) ...[
                  SizedBox(height: spacing.s1),
                  Text(
                    widget.subtitle!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                ],
                SizedBox(height: spacing.s4),
              ],
              if (canExpand) Expanded(child: widget.child) else widget.child,
            ],
          );
        },
      ),
    );

    if (!widget.showTopHighlight) return content;

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  colors.textInverse.withValues(alpha: 0.08),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Material(
          color: Colors.transparent,
          child: InkWell(onTap: widget.onTap, child: content),
        ),
      ],
    );
  }

  BorderRadius _borderRadius(AppSpacingTheme spacing) {
    return widget.borderRadius ??
        BorderRadius.circular(
          widget.variant == AppCardVariant.standard
              ? spacing.radiusXl
              : spacing.radiusMd,
        );
  }
}

class AppStatCard extends StatelessWidget {
  const AppStatCard({
    required this.label,
    required this.value,
    super.key,
    this.delta,
    this.isPositive = true,
  });

  final String label;
  final String value;
  final String? delta;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    return AppCard(
      variant: AppCardVariant.stat,
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: spacing.s4, vertical: spacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colors.textSecondary,
            ),
          ),
          SizedBox(height: spacing.s1),
          Row(
            children: [
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'GeistMono',
                ),
              ),
              if (delta != null) ...[
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.s2,
                    vertical: spacing.s1,
                  ),
                  decoration: BoxDecoration(
                    color: isPositive
                        ? colors.semanticSuccessBg
                        : colors.semanticErrorBg,
                    borderRadius: BorderRadius.circular(spacing.radiusFull),
                  ),
                  child: Text(
                    delta!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isPositive
                          ? colors.semanticSuccess
                          : colors.semanticError,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

enum StarkonCardType { standard, media, stat }

class StarkonCard extends AppCard {
  StarkonCard({
    required super.child,
    super.key,
    StarkonCardType type = StarkonCardType.standard,
    super.onTap,
    super.padding,
    super.borderRadius,
    super.backgroundColor,
    super.border,
    super.width,
    super.height,
  }) : super(
          variant: switch (type) {
            StarkonCardType.standard => AppCardVariant.standard,
            StarkonCardType.media => AppCardVariant.media,
            StarkonCardType.stat => AppCardVariant.stat,
          },
        );
}

class StarkonStatCard extends AppStatCard {
  const StarkonStatCard({
    required super.label,
    required super.value,
    super.key,
    super.delta,
    super.isPositive,
  });
}
