import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/design_tokens.dart';

enum StarkonCardType { standard, media, stat }

class StarkonCard extends StatefulWidget {
  const StarkonCard({
    super.key,
    required this.child,
    this.type = StarkonCardType.standard,
    this.onTap,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.border,
    this.width,
    this.height,
  });

  final Widget child;
  final StarkonCardType type;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final BoxBorder? border;
  final double? width;
  final double? height;

  @override
  State<StarkonCard> createState() => _StarkonCardState();
}

class _StarkonCardState extends State<StarkonCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return GestureDetector(
      onTapDown: (_) {
        if (widget.onTap != null) {
          setState(() => _isPressed = true);
          HapticFeedback.lightImpact();
        }
      },
      onTapUp: (_) {
        if (widget.onTap != null) {
          setState(() => _isPressed = false);
        }
      },
      onTapCancel: () {
        if (widget.onTap != null) {
          setState(() => _isPressed = false);
        }
      },
      onTap: widget.onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        width: widget.width,
        height: widget.height,
        transform: _isPressed ? Matrix4.diagonal3Values(0.99, 0.99, 1.0) : Matrix4.identity(),
        transformAlignment: Alignment.center,
        padding: widget.padding ?? (widget.type == StarkonCardType.stat ? EdgeInsets.zero : EdgeInsets.all(spacing.s4)),
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? (_isPressed ? tokens.surfaceRaised : tokens.surfaceDefault),
          borderRadius: widget.borderRadius ?? BorderRadius.circular(widget.type == StarkonCardType.standard ? spacing.radiusXl : spacing.radiusMd),
          border: widget.border ?? (theme.brightness == Brightness.dark ? Border.all(color: tokens.borderDefault, width: 1) : null),
          boxShadow: [
            if (widget.type == StarkonCardType.standard)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                offset: const Offset(0, 4),
                blurRadius: 16,
              ),
            if (widget.type == StarkonCardType.media)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                offset: const Offset(0, 2),
                blurRadius: 8,
              ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}

class StarkonStatCard extends StatelessWidget {
  const StarkonStatCard({
    super.key,
    required this.label,
    required this.value,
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
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return StarkonCard(
      type: StarkonCardType.stat,
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: spacing.s4, vertical: spacing.s3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textSecondary,
            ),
          ),
          SizedBox(height: spacing.s1),
          Row(
            children: [
              Text(
                value,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'GeistMono', // Using GoogleFonts indirectly
                ),
              ),
              if (delta != null) ...[
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: spacing.s2, vertical: spacing.s1),
                  decoration: BoxDecoration(
                    color: isPositive ? tokens.semanticSuccessBg : tokens.semanticErrorBg,
                    borderRadius: BorderRadius.circular(spacing.radiusFull),
                  ),
                  child: Text(
                    delta!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isPositive ? tokens.semanticSuccess : tokens.semanticError,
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
