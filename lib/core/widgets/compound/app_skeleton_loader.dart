import 'package:flutter/material.dart';

import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';
import 'app_skeleton_avatar.dart';
import 'app_skeleton_box.dart';
import 'app_skeleton_card.dart';
import 'app_skeleton_list_item.dart';
import 'app_skeleton_text.dart';

/// Çoklu skeleton placeholder'ı tek controller ile senkron shimmer içinde sunar.
///
/// Ekranlar kart, liste satırı veya metin varyantlarından birini seçip adet
/// belirterek hızlı loading durumları oluşturabilir. Tüm alt bileşenler aynı
/// `AnimationController` üzerinden beslendiği için shimmer animasyonu eşzamanlıdır.
enum AppSkeletonVariant { card, listItem, text }

class AppSkeletonLoader extends StatefulWidget {
  const AppSkeletonLoader({
    super.key,
    this.count = 1,
    this.variant = AppSkeletonVariant.card,
  });

  const AppSkeletonLoader.card({
    super.key,
    this.count = 1,
  }) : variant = AppSkeletonVariant.card;

  const AppSkeletonLoader.listItem({
    super.key,
    this.count = 1,
  }) : variant = AppSkeletonVariant.listItem;

  const AppSkeletonLoader.text({
    super.key,
    this.count = 1,
  }) : variant = AppSkeletonVariant.text;

  final int count;
  final AppSkeletonVariant variant;

  @override
  State<AppSkeletonLoader> createState() => _AppSkeletonLoaderState();
}

class _AppSkeletonLoaderState extends State<AppSkeletonLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).spacing;

    return AppSkeletonShimmerScope(
      controller: _controller,
      child: Column(
        children: [
          for (var i = 0; i < widget.count; i++) ...[
            _buildVariant(),
            if (i != widget.count - 1) SizedBox(height: spacing.s2),
          ],
        ],
      ),
    );
  }

  Widget _buildVariant() {
    return switch (widget.variant) {
      AppSkeletonVariant.card => const AppSkeletonCard(),
      AppSkeletonVariant.listItem => const AppSkeletonListItem(),
      AppSkeletonVariant.text => const AppSkeletonTextBlock(),
    };
  }
}

/// Sade metin blokları için kullanılan hazır skeleton kompozisyonudur.
class AppSkeletonTextBlock extends StatelessWidget {
  const AppSkeletonTextBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSkeletonText(widthFraction: 0.95, style: AppTextStyle.body),
        SizedBox(height: 8),
        AppSkeletonText(widthFraction: 0.72, style: AppTextStyle.body),
      ],
    );
  }
}

class AppSkeletonListTile extends AppSkeletonListItem {
  const AppSkeletonListTile({super.key});
}

class StarkonSkeleton extends StatelessWidget {
  const StarkonSkeleton({
    super.key,
    this.width,
    this.height,
    this.borderRadius,
    this.isCircle = false,
  });

  const StarkonSkeleton.circle({
    required double size,
    super.key,
  })  : width = size,
        height = size,
        borderRadius = AppSpacing.radiusFull,
        isCircle = true;

  const StarkonSkeleton.card({
    super.key,
    this.width,
    this.height = 120,
  })  : borderRadius = AppSpacing.radiusXl,
        isCircle = false;

  final double? width;
  final double? height;
  final double? borderRadius;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    if (isCircle) {
      return AppSkeletonAvatar(size: width ?? height ?? 40);
    }

    return AppSkeletonBox(
      width: width ?? double.infinity,
      height: height ?? 16,
      borderRadius: borderRadius ?? AppSpacing.radiusMd,
    );
  }
}

class StarkonSkeletonListTile extends AppSkeletonListItem {
  const StarkonSkeletonListTile({super.key});
}
