import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/home_placeholders.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the sample_items feature pattern:
/// provider → use case → repository → data source.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const _topics = [
    'All Topics',
    'Modern UI',
    'Flutter Tips',
    'Design Trends',
  ];

  static const _tabs = ['Active', 'Finished', 'Personal', 'Work'];

  int _selectedTopicIndex = 0;
  int _selectedTabIndex = 0;
  String _searchQuery = '';

  late final List<_ExploreItem> _items = [
    const _ExploreItem(
      title: 'Mastering Glassmorphism',
      meta: 'Tutorial • 12m',
      topic: 'Modern UI',
      tab: 'Active',
      imageSeed: 'glassmorphism',
      isLive: true,
    ),
    const _ExploreItem(
      title: 'Top 5 Animation Libs',
      meta: 'Resources • 8m',
      topic: 'Flutter Tips',
      tab: 'Active',
      imageSeed: 'animation',
    ),
    const _ExploreItem(
      title: 'Minimalism vs. Brutalism',
      meta: 'Analysis • 15m',
      topic: 'Design Trends',
      tab: 'Finished',
      imageSeed: 'brutalism',
    ),
    const _ExploreItem(
      title: 'AI Reshaping Workflows',
      meta: 'AI • 10m',
      topic: 'Design Trends',
      tab: 'Work',
      imageSeed: 'workflows',
      isLive: true,
    ),
    const _ExploreItem(
      title: 'Flutter 2026 Roadmap',
      meta: 'Updates • 5m',
      topic: 'Flutter Tips',
      tab: 'Personal',
      imageSeed: 'roadmap',
    ),
    const _ExploreItem(
      title: 'Obsidian UI Mastery',
      meta: 'Design • 20m',
      topic: 'Modern UI',
      tab: 'Work',
      imageSeed: 'obsidian',
    ),
    const _ExploreItem(
      title: 'State Management Patterns',
      meta: 'Tutorial • 14m',
      topic: 'Flutter Tips',
      tab: 'Finished',
      imageSeed: 'state',
    ),
    const _ExploreItem(
      title: 'Building Better Design Systems',
      meta: 'Framework • 11m',
      topic: 'Modern UI',
      tab: 'Personal',
      imageSeed: 'systems',
      isLive: true,
    ),
  ];

  List<_ExploreItem> get _filteredItems {
    final selectedTopic = _topics[_selectedTopicIndex];
    final selectedTab = _tabs[_selectedTabIndex];
    final query = _searchQuery.trim().toLowerCase();

    return _items.where((item) {
      final topicMatches =
          selectedTopic == 'All Topics' || item.topic == selectedTopic;
      final tabMatches = item.tab == selectedTab;
      final queryMatches =
          query.isEmpty ||
          item.title.toLowerCase().contains(query) ||
          item.meta.toLowerCase().contains(query) ||
          item.topic.toLowerCase().contains(query);
      return topicMatches && tabMatches && queryMatches;
    }).toList();
  }

  void _selectTopic(int index) {
    if (_selectedTopicIndex == index) return;
    setState(() => _selectedTopicIndex = index);
  }

  void _selectTab(int index) {
    if (_selectedTabIndex == index) return;
    setState(() => _selectedTabIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final filteredItems = _filteredItems;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppAppBar(
        showBlur: false,
        title: Text(
          l10n.appTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
            color: tokens.accentPrimary,
            letterSpacing: -1,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.notifications_none_rounded,
              color: tokens.accentPrimary,
            ),
            onPressed: () => context.push(RoutePaths.notifications),
          ),
        ],
      ),
      body: ColoredBox(
        color: tokens.bgPrimary,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(spacing.s6),
                child: Container(
                  height: 52,
                  padding: EdgeInsets.symmetric(horizontal: spacing.s4),
                  decoration: BoxDecoration(
                    color: tokens.surfaceDefault,
                    borderRadius: BorderRadius.circular(spacing.radiusFull),
                    border: Border.all(
                      color: tokens.borderDefault.withValues(alpha: 0.6),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 14,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search_rounded, color: tokens.textTertiary),
                      SizedBox(width: spacing.s3),
                      Expanded(
                        child: TextField(
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: tokens.textPrimary,
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.exploreSearchHint,
                            hintStyle: theme.textTheme.bodyMedium?.copyWith(
                              color: tokens.textSecondary,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: spacing.s6),
                  itemCount: _topics.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(width: spacing.s2),
                  itemBuilder: (context, index) {
                    return _FilterChip(
                      label: _topicLabel(context, _topics[index]),
                      isSelected: index == _selectedTopicIndex,
                      onTap: () => _selectTopic(index),
                    );
                  },
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: spacing.s6)),
            SliverPersistentHeader(
              pinned: true,
              delegate: _CategoryTabsDelegate(
                backgroundColor: tokens.bgPrimary,
                tabs: _tabs.map((tab) => _tabLabel(context, tab)).toList(),
                selectedIndex: _selectedTabIndex,
                onSelected: _selectTab,
              ),
            ),
            if (filteredItems.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.all(spacing.s6),
                  child: _EmptyExploreState(
                    title: l10n.exploreEmptyTitle,
                    subtitle: l10n.exploreEmptySubtitle,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.all(spacing.s6),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: spacing.s4,
                    crossAxisSpacing: spacing.s4,
                    childAspectRatio: 0.68,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return _ExploreCard(item: filteredItems[index]);
                  }, childCount: filteredItems.length),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }

  String _topicLabel(BuildContext context, String topic) {
    final l10n = AppLocalizations.of(context)!;
    return switch (topic) {
      'All Topics' => l10n.exploreTopicAll,
      'Modern UI' => l10n.exploreTopicModernUi,
      'Flutter Tips' => l10n.exploreTopicFlutterTips,
      'Design Trends' => l10n.exploreTopicDesignTrends,
      _ => topic,
    };
  }

  String _tabLabel(BuildContext context, String tab) {
    final l10n = AppLocalizations.of(context)!;
    return switch (tab) {
      'Active' => l10n.exploreTabActive,
      'Finished' => l10n.exploreTabFinished,
      'Personal' => l10n.exploreTabPersonal,
      'Work' => l10n.exploreTabWork,
      _ => tab,
    };
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(spacing.radiusFull),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: EdgeInsets.symmetric(horizontal: spacing.s4),
          decoration: BoxDecoration(
            color: isSelected ? tokens.accentPrimary : tokens.surfaceDefault,
            borderRadius: BorderRadius.circular(spacing.radiusFull),
            border: Border.all(
              color: isSelected ? tokens.accentPrimary : tokens.borderDefault,
              width: 0.5,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: tokens.accentPrimary.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: isSelected ? tokens.textOnAccent : tokens.textSecondary,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryTabsDelegate extends SliverPersistentHeaderDelegate {
  _CategoryTabsDelegate({
    required this.backgroundColor,
    required this.tabs,
    required this.selectedIndex,
    required this.onSelected,
  });

  final Color backgroundColor;
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return AppTabBar(
      backgroundColor: backgroundColor,
      tabs: tabs,
      selectedIndex: selectedIndex,
      onSelected: onSelected,
    );
  }

  @override
  double get maxExtent => 50;

  @override
  double get minExtent => 50;

  @override
  bool shouldRebuild(covariant _CategoryTabsDelegate oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.tabs.length != tabs.length;
  }
}

class _ExploreCard extends StatelessWidget {
  const _ExploreCard({required this.item});

  final _ExploreItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;

    return GestureDetector(
      onTap: () => context.push(RoutePaths.detail),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Positioned.fill(
                  child: HomePlaceholderMedia(
                    seed: item.imageSeed,
                    icon: Icons.auto_awesome_rounded,
                    borderRadius: BorderRadius.circular(spacing.radiusXl),
                  ),
                ),
                if (item.isLive)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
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
                                  color: tokens.accentSecondary.withValues(
                                    alpha: 0.5,
                                  ),
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n.exploreLiveBadge,
                            style: const TextStyle(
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
          SizedBox(
            height: 62,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: spacing.s1),
                Text(
                  item.meta.toUpperCase(),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: tokens.textSecondary,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyExploreState extends StatelessWidget {
  const _EmptyExploreState({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Container(
      padding: EdgeInsets.all(spacing.s6),
      decoration: BoxDecoration(
        color: tokens.surfaceDefault,
        borderRadius: BorderRadius.circular(spacing.radius2xl),
        border: Border.all(color: tokens.borderDefault),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.filter_alt_off_rounded,
            color: tokens.textTertiary,
            size: 28,
          ),
          SizedBox(height: spacing.s3),
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: spacing.s2),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ExploreItem {
  const _ExploreItem({
    required this.title,
    required this.meta,
    required this.topic,
    required this.tab,
    required this.imageSeed,
    this.isLive = false,
  });

  final String title;
  final String meta;
  final String topic;
  final String tab;
  final String imageSeed;
  final bool isLive;
}
