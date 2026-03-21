import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Full-bleed Hero Image
              SliverToBoxAdapter(
                child: Stack(
                  children: [
                    Container(
                      height: 380,
                      decoration: BoxDecoration(
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://picsum.photos/seed/detail/800/1200',
                          ),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 40,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                    ),
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.4),
                              Colors.transparent,
                              tokens.bgPrimary.withValues(alpha: 0.8),
                              tokens.bgPrimary,
                            ],
                            stops: const [0, 0.4, 0.8, 1],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 24,
                      left: 24,
                      right: 24,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              _MetaChip(
                                label: 'Design',
                                color: tokens.accentPrimary,
                              ),
                              const SizedBox(width: 8),
                              _MetaChip(
                                label: '2026',
                                color: tokens.accentSecondary,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'The Future of Mobile Interface Design',
                            style: theme.textTheme.displayLarge?.copyWith(
                              fontSize: 32,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Content
              SliverPadding(
                padding: EdgeInsets.all(spacing.s6),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 20,
                          backgroundImage: NetworkImage(
                            'https://i.pravatar.cc/150?u=author',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'By Elena Rodriguez',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              'Senior Product Designer',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: tokens.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        AppButton.secondary(
                          onPressed: () {},
                          height: 36,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: const Text('Follow'),
                        ),
                      ],
                    ),
                    SizedBox(height: spacing.s8),
                    Text(
                      'As we approach 2026, the boundaries between human intuition and machine precision are blurring. The "Warm Precision" design language aims to bridge this gap by combining the clinical efficiency of modern tools with the organic warmth that humans crave in their daily digital interactions.\n\nIn this deep dive, we explore how semantic tokens, backdrop blurs, and micro-interactions create an environment where content is the hero, and the interface is a silent, supportive companion.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        height: 1.6,
                        color: tokens.textPrimary,
                      ),
                    ),
                    SizedBox(height: spacing.s8),
                    Text('Related Projects', style: theme.textTheme.titleLarge),
                    SizedBox(height: spacing.s4),
                    SizedBox(
                      height: 100,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 4,
                        separatorBuilder: (context, index) =>
                            SizedBox(width: spacing.s4),
                        itemBuilder: (context, index) {
                          return SizedBox(
                            width: 100,
                            child: AppCard(
                              variant: AppCardVariant.media,
                              padding: EdgeInsets.zero,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                  spacing.radiusMd,
                                ),
                                child: Image.network(
                                  'https://picsum.photos/seed/${index + 100}/200/200',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: spacing.s12 * 2),
                  ]),
                ),
              ),
            ],
          ),

          // Floating Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: tokens.bgOverlay.withValues(alpha: 0.6),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_back,
                      color: tokens.textPrimary,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Sticky Bottom Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                    24,
                    16,
                    24,
                    MediaQuery.of(context).padding.bottom + 16,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.bgOverlay.withValues(alpha: 0.8),
                    border: Border(
                      top: BorderSide(color: tokens.borderDefault),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 52,
                        child: AppButton.secondary(
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                          child: Icon(
                            Icons.favorite_border,
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 52,
                        child: AppButton.secondary(
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                          child: Icon(
                            Icons.share_outlined,
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: AppButton.primary(
                          onPressed: () {},
                          child: const Text('Read Full Article'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
