import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';

/// Uygulamadaki tüm birincil ve ikincil çağrı alanlarını tek API altında toplar.
///
/// `primary`, `secondary`, `ghost` ve `icon` varyantlarını destekler.
/// Onboarding, auth, detail, modal ve toolbar aksiyonlarında kullanılması
/// hedeflenir.
enum AppButtonVariant { primary, secondary, ghost, icon }

class AppButton extends StatefulWidget {
  const AppButton({
    required this.onPressed,
    required this.child,
    super.key,
    this.variant = AppButtonVariant.primary,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
  });

  const AppButton.primary({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
  }) : variant = AppButtonVariant.primary;

  const AppButton.secondary({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
  }) : variant = AppButtonVariant.secondary;

  const AppButton.ghost({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 52,
    this.padding,
  }) : variant = AppButtonVariant.ghost;

  const AppButton.icon({
    required this.onPressed,
    required this.child,
    super.key,
    this.isFullWidth = false,
    this.isLoading = false,
    this.leading,
    this.height = 48,
    this.padding,
  }) : variant = AppButtonVariant.icon;

  final VoidCallback? onPressed;
  final Widget child;
  final AppButtonVariant variant;
  final bool isFullWidth;
  final bool isLoading;
  final Widget? leading;
  final double height;
  final EdgeInsetsGeometry? padding;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;

    final content = widget.isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(
                widget.variant == AppButtonVariant.primary
                    ? colors.textOnAccent
                    : colors.accentPrimary,
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.leading != null) ...[
                widget.leading!,
                SizedBox(width: spacing.s2),
              ],
              Flexible(child: widget.child),
            ],
          );

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onPressed == null) return;
        setState(() => _isPressed = true);
        HapticFeedback.mediumImpact();
      },
      onTapUp: (_) {
        if (widget.onPressed == null) return;
        setState(() => _isPressed = false);
      },
      onTapCancel: () {
        if (widget.onPressed == null) return;
        setState(() => _isPressed = false);
      },
      onTap: widget.isLoading ? null : widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        transform: _isPressed
            ? Matrix4.diagonal3Values(0.97, 0.97, 1)
            : Matrix4.identity(),
        transformAlignment: Alignment.center,
        height: widget.height,
        width: widget.isFullWidth ? double.infinity : null,
        padding: widget.padding ?? EdgeInsets.symmetric(horizontal: spacing.s6),
        decoration: _decoration(colors, spacing),
        child: Center(
          child: DefaultTextStyle.merge(
            style: theme.textTheme.titleMedium?.copyWith(
              color: _foreground(colors),
              fontWeight: FontWeight.w600,
            ),
            child: content,
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration(AppColors colors, AppSpacingTheme spacing) {
    switch (widget.variant) {
      case AppButtonVariant.primary:
        return BoxDecoration(
          color: widget.onPressed == null
              ? colors.accentPrimaryDim.withValues(alpha: 0.5)
              : _isPressed
                  ? colors.accentPrimaryDim
                  : colors.accentPrimary,
          borderRadius: BorderRadius.circular(spacing.radiusXl),
          boxShadow: [
            BoxShadow(
              color: colors.accentPrimary.withValues(alpha: 0.35),
              offset: const Offset(0, 8),
              blurRadius: 24,
            ),
          ],
        );
      case AppButtonVariant.secondary:
        return BoxDecoration(
          color: _isPressed ? colors.surfaceRaised : colors.surfaceDefault,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          border: Border.all(color: colors.borderStrong, width: 1.5),
        );
      case AppButtonVariant.ghost:
      case AppButtonVariant.icon:
        return BoxDecoration(
          color: _isPressed ? colors.surfaceRaised : Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
        );
    }
  }

  Color _foreground(AppColors colors) {
    switch (widget.variant) {
      case AppButtonVariant.primary:
        return colors.textOnAccent;
      case AppButtonVariant.secondary:
        return colors.textPrimary;
      case AppButtonVariant.ghost:
      case AppButtonVariant.icon:
        return colors.accentPrimary;
    }
  }
}

enum StarkonButtonType { primary, secondary, ghost, icon }

class StarkonButton extends AppButton {
  StarkonButton({
    required super.onPressed,
    required super.child,
    super.key,
    StarkonButtonType type = StarkonButtonType.primary,
    super.isFullWidth,
    super.isLoading,
    Widget? icon,
    super.height,
    super.padding,
  }) : super(
          variant: switch (type) {
            StarkonButtonType.primary => AppButtonVariant.primary,
            StarkonButtonType.secondary => AppButtonVariant.secondary,
            StarkonButtonType.ghost => AppButtonVariant.ghost,
            StarkonButtonType.icon => AppButtonVariant.icon,
          },
          leading: icon,
        );

  const StarkonButton.primary({
    required super.onPressed,
    required super.child,
    super.key,
    super.isFullWidth,
    super.isLoading,
    Widget? icon,
    super.height,
    super.padding,
  }) : super.primary(leading: icon);

  const StarkonButton.secondary({
    required super.onPressed,
    required super.child,
    super.key,
    super.isFullWidth,
    super.isLoading,
    Widget? icon,
    super.height,
    super.padding,
  }) : super.secondary(leading: icon);

  const StarkonButton.ghost({
    required super.onPressed,
    required super.child,
    super.key,
    super.isFullWidth,
    super.isLoading,
    Widget? icon,
    super.height,
    super.padding,
  }) : super.ghost(leading: icon);
}
