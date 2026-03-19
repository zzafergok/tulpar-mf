import 'package:flutter/material.dart';

class GlowEffect extends StatelessWidget {
  const GlowEffect({
    required this.child,
    this.color,
    this.blurRadius = 20.0,
    this.spreadRadius = 1.0,
    this.opacity = 0.2,
    super.key,
  });

  final Widget child;
  final Color? color;
  final double blurRadius;
  final double spreadRadius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final glowColor = color ?? Theme.of(context).colorScheme.primary;

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: glowColor.withValues(alpha: opacity),
            blurRadius: blurRadius,
            spreadRadius: spreadRadius,
          ),
        ],
      ),
      child: child,
    );
  }
}
