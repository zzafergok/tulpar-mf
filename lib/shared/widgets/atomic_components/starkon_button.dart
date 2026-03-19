import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/design_tokens.dart';

enum StarkonButtonType { primary, secondary, ghost, icon }

class StarkonButton extends StatefulWidget {
  const StarkonButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.type = StarkonButtonType.primary,
    this.isFullWidth = false,
    this.isLoading = false,
    this.icon,
    this.height = 52,
    this.padding,
  });

  const StarkonButton.primary({
    super.key,
    required this.onPressed,
    required this.child,
    this.isFullWidth = false,
    this.isLoading = false,
    this.icon,
    this.height = 52,
    this.padding,
  }) : type = StarkonButtonType.primary;

  const StarkonButton.secondary({
    super.key,
    required this.onPressed,
    required this.child,
    this.isFullWidth = false,
    this.isLoading = false,
    this.icon,
    this.height = 52,
    this.padding,
  }) : type = StarkonButtonType.secondary;

  const StarkonButton.ghost({
    super.key,
    required this.onPressed,
    required this.child,
    this.isFullWidth = false,
    this.isLoading = false,
    this.icon,
    this.height = 52,
    this.padding,
  }) : type = StarkonButtonType.ghost;

  final VoidCallback? onPressed;
  final Widget child;
  final StarkonButtonType type;
  final bool isFullWidth;
  final bool isLoading;
  final Widget? icon;
  final double height;
  final EdgeInsetsGeometry? padding;

  @override
  State<StarkonButton> createState() => _StarkonButtonState();
}

class _StarkonButtonState extends State<StarkonButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    Widget current = widget.child;

    if (widget.isLoading) {
      current = SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            widget.type == StarkonButtonType.primary ? tokens.textOnAccent : tokens.accentPrimary,
          ),
        ),
      );
    } else if (widget.icon != null) {
      current = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          widget.icon!,
          SizedBox(width: spacing.s2),
          widget.child,
        ],
      );
    }

    final Matrix4 transform = _isPressed ? Matrix4.diagonal3Values(0.97, 0.97, 1.0) : Matrix4.identity();

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onPressed != null) {
          setState(() => _isPressed = true);
          HapticFeedback.mediumImpact();
        }
      },
      onTapUp: (_) {
        if (widget.onPressed != null) {
          setState(() => _isPressed = false);
        }
      },
      onTapCancel: () {
        if (widget.onPressed != null) {
          setState(() => _isPressed = false);
        }
      },
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        transform: transform,
        transformAlignment: Alignment.center,
        height: widget.height,
        width: widget.isFullWidth ? double.infinity : null,
        padding: widget.padding ?? EdgeInsets.symmetric(horizontal: spacing.s6),
        decoration: _buildDecoration(tokens, spacing),
        child: Center(
          child: DefaultTextStyle.merge(
            style: theme.textTheme.titleMedium?.copyWith(
              color: _getTextColor(tokens),
              fontWeight: FontWeight.w600,
            ),
            child: current,
          ),
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration(StarkonColors tokens, StarkonSpacing spacing) {
    switch (widget.type) {
      case StarkonButtonType.primary:
        return BoxDecoration(
          color: widget.onPressed == null ? tokens.accentPrimaryDim : (_isPressed ? tokens.accentPrimaryDim : tokens.accentPrimary),
          borderRadius: BorderRadius.circular(spacing.radiusXl),
          boxShadow: [
            BoxShadow(
              color: tokens.accentPrimary.withValues(alpha: 0.35),
              offset: const Offset(0, 8),
              blurRadius: 24,
            ),
          ],
        );
      case StarkonButtonType.secondary:
        return BoxDecoration(
          color: _isPressed ? tokens.surfaceRaised : Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
          border: Border.all(
            color: tokens.borderStrong,
            width: 1.5,
          ),
        );
      case StarkonButtonType.ghost:
      case StarkonButtonType.icon:
        return BoxDecoration(
          color: _isPressed ? tokens.surfaceRaised : Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.radiusLg),
        );
    }
  }

  Color _getTextColor(StarkonColors tokens) {
    switch (widget.type) {
      case StarkonButtonType.primary:
        return tokens.textOnAccent;
      case StarkonButtonType.secondary:
        return tokens.textPrimary;
      case StarkonButtonType.ghost:
      case StarkonButtonType.icon:
        return tokens.accentPrimary;
    }
  }
}
