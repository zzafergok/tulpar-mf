import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../core/theme/design_tokens.dart';

class StarkonBottomNav extends StatelessWidget {
  const StarkonBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<StarkonBottomNavItem> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.s6,
        0,
        spacing.s6,
        bottomPadding > 0 ? bottomPadding * 0.8 : spacing.s4,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              color: tokens.bgOverlay.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(spacing.radiusFull),
              border: Border.all(
                color: tokens.borderStrong,
                width: 1,
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: spacing.s4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isSelected = index == currentIndex;

                return GestureDetector(
                  onTap: () => onTap(index),
                  behavior: HitTestBehavior.opaque,
                  child: _NavItemIcon(
                    icon: item.icon,
                    isSelected: isSelected,
                    activeColor: tokens.accentPrimary,
                    inactiveColor: tokens.textTertiary,
                    subtleAccent: tokens.accentPrimarySubtle,
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItemIcon extends StatefulWidget {
  const _NavItemIcon({
    required this.icon,
    required this.isSelected,
    required this.activeColor,
    required this.inactiveColor,
    required this.subtleAccent,
  });

  final Widget icon;
  final bool isSelected;
  final Color activeColor;
  final Color inactiveColor;
  final Color subtleAccent;

  @override
  State<_NavItemIcon> createState() => _NavItemIconState();
}

class _NavItemIconState extends State<_NavItemIcon> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.15), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.15, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void didUpdateWidget(covariant _NavItemIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: widget.isSelected ? widget.subtleAccent : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: IconTheme(
          data: IconThemeData(
            color: widget.isSelected ? widget.activeColor : widget.inactiveColor,
            size: 24,
            fill: widget.isSelected ? 1.0 : 0.0,
          ),
          child: widget.icon,
        ),
      ),
    );
  }
}

class StarkonBottomNavItem {
  const StarkonBottomNavItem({
    required this.icon,
    required this.label,
  });

  final Widget icon;
  final String label;
}
