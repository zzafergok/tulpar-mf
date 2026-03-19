import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../shared/widgets/navigation/starkon_app_bar.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: StarkonAppBar(
        title: Text(
          'Starkon',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: tokens.accentPrimary,
            letterSpacing: -1,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none_rounded, color: tokens.accentPrimary),
            onPressed: () => context.push(RoutePaths.notifications),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(spacing.s6),
              child: Container(
                height: 52,
                padding: EdgeInsets.symmetric(horizontal: spacing.s4),
                decoration: BoxDecoration(
                  color: tokens.surfaceDefault,
                  borderRadius: BorderRadius.circular(spacing.radiusFull),
                  border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded, color: tokens.textTertiary),
                    SizedBox(width: spacing.s3),
                    Expanded(
                      child: TextField(
                        style: theme.textTheme.bodyMedium,
                        decoration: InputDecoration(
                          hintText: 'Search tutorials & inspiration...',
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(color: tokens.textTertiary),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                    Icon(Icons.mic_none_rounded, color: tokens.textTertiary),
                  ],
                ),
              ),
            ),
          ),

          // Horizontal Filter Chips
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: spacing.s6),
                children: [
                  _FilterChip(label: 'All Topics', isSelected: true),
                  SizedBox(width: spacing.s2),
                  _FilterChip(label: 'Modern UI', isSelected: false),
                  SizedBox(width: spacing.s2),
                  _FilterChip(label: 'Flutter Tips', isSelected: false),
                  SizedBox(width: spacing.s2),
                  _FilterChip(label: 'Design Trends', isSelected: false),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: spacing.s6)),

          // Sticky Category Tabs
          SliverPersistentHeader(
            pinned: true,
            delegate: _CategoryTabsDelegate(
              backgroundColor: tokens.bgPrimary.withValues(alpha: 0.95),
              tokens: tokens,
              spacing: spacing,
            ),
          ),

          // Content Grid
          SliverPadding(
            padding: EdgeInsets.all(spacing.s6),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: spacing.s4,
                crossAxisSpacing: spacing.s4,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _ExploreCard(index: index);
                },
                childCount: 6,
              ),
            ),
          ),

          // Bottom padding for navigation bar
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.isSelected});
  final String label;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.s4),
      decoration: BoxDecoration(
        color: isSelected ? tokens.accentPrimary : tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        border: Border.all(
          color: isSelected ? tokens.accentPrimary : tokens.borderDefault,
          width: 0.5,
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected ? tokens.bgPrimary : tokens.textSecondary,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _CategoryTabsDelegate extends SliverPersistentHeaderDelegate {
  _CategoryTabsDelegate({
    required this.backgroundColor,
    required this.tokens,
    required this.spacing,
  });

  final Color backgroundColor;
  final StarkonColors tokens;
  final StarkonSpacing spacing;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: backgroundColor,
      child: Column(
        children: [
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _TabItem(label: 'Active', isSelected: true, tokens: tokens),
                _TabItem(label: 'Finished', isSelected: false, tokens: tokens),
                _TabItem(label: 'Personal', isSelected: false, tokens: tokens),
                _TabItem(label: 'Work', isSelected: false, tokens: tokens),
              ],
            ),
          ),
          Container(
            height: 1,
            color: tokens.borderDefault.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => 50.0;

  @override
  double get minExtent => 50.0;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}

class _TabItem extends StatelessWidget {
  const _TabItem({required this.label, required this.isSelected, required this.tokens});
  final String label;
  final bool isSelected;
  final StarkonColors tokens;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: isSelected ? tokens.accentPrimary : tokens.textTertiary,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        if (isSelected)
          Container(
            margin: const EdgeInsets.only(top: 8),
            height: 3,
            width: 24,
            decoration: BoxDecoration(
              color: tokens.accentPrimary,
              borderRadius: BorderRadius.circular(spacing.radiusFull),
            ),
          ),
      ],
    );
  }
}

class _ExploreCard extends StatelessWidget {
  const _ExploreCard({required this.index});
  final int index;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    final titles = [
      'Mastering Glassmorphism',
      'Top 5 Animation Libs',
      'Minimalism vs. Brutalism',
      'AI Reshaping Workflows',
      'Flutter 2026 Roadmap',
      'Obsidian UI Mastery',
    ];

    final tags = [
      'Tutorial • 12m',
      'Resources • 8m',
      'Analysis • 15m',
      'AI • 10m',
      'Updates • 5m',
      'Design • 20m',
    ];

    return GestureDetector(
      onTap: () => context.push(RoutePaths.detail),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(spacing.radiusXl),
                    border: Border.all(color: tokens.borderDefault.withValues(alpha: 0.5)),
                    image: DecorationImage(
                      image: NetworkImage('https://picsum.photos/seed/${index + 500}/400/500'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                if (index % 3 == 0)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(spacing.radiusSm),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: tokens.accentSecondary,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: tokens.accentSecondary.withValues(alpha: 0.5),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            'LIVE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Geist Mono',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: spacing.s3),
          Text(
            titles[index % titles.length],
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 2),
          Text(
            tags[index % tags.length].toUpperCase(),
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textTertiary,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              fontFamily: 'Geist Mono',
            ),
          ),
        ],
      ),
    );
  }
}
