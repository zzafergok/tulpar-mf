import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/design_tokens.dart';

class StarkonSkeleton extends StatelessWidget {
  const StarkonSkeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.isCircle = false,
  });

  const StarkonSkeleton.circle({
    super.key,
    required double size,
  })  : width = size,
        height = size,
        borderRadius = null,
        isCircle = true;

  const StarkonSkeleton.card({
    super.key,
    this.width,
    this.height = 120,
  })  : borderRadius = null,
        isCircle = false;

  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    final baseColor = tokens.surfaceDefault;
    final highlightColor = tokens.surfaceRaised;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      period: const Duration(milliseconds: 1200),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: baseColor,
          borderRadius: borderRadius ?? (isCircle ? BorderRadius.circular(spacing.radiusFull) : BorderRadius.circular(spacing.radiusMd)),
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        ),
      ),
    );
  }
}

class StarkonSkeletonListTile extends StatelessWidget {
  const StarkonSkeletonListTile({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: spacing.s6, vertical: spacing.s3),
      child: Row(
        children: [
          const StarkonSkeleton.circle(size: 40),
          SizedBox(width: spacing.s4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StarkonSkeleton(height: 16, width: 140),
                SizedBox(height: spacing.s2),
                const StarkonSkeleton(height: 12, width: 100),
              ],
            ),
          ),
          const StarkonSkeleton(height: 20, width: 40),
        ],
      ),
    );
  }
}
