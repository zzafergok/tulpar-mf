import 'package:flutter/material.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import '../../../../app/router/app_route_data.dart';
import '../../../../core/theme/design_tokens.dart';
import '../../../../core/widgets/index.dart';
import '../widgets/explore_category_tabs_delegate.dart';
import '../widgets/explore_data.dart';
import '../widgets/explore_grid.dart';
import '../widgets/explore_item.dart';
import '../widgets/explore_search_section.dart';
import '../widgets/explore_topic_filters_section.dart';

/// Showcase screen. Uses static/local data intentionally.
///
/// TODO: To connect to a real data source, follow the sample_items feature pattern:
/// provider → use case → repository → data source.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<ExploreItem> _items = ExploreData.getItems();
  int _selectedTopicIndex = 0;
  int _selectedTabIndex = 0;
  String _searchQuery = '';

  List<ExploreItem> get _filteredItems {
    final selectedTopic = ExploreData.topics[_selectedTopicIndex];
    final selectedTab = ExploreData.tabs[_selectedTabIndex];
    final query = _searchQuery.trim().toLowerCase();

    return _items.where((item) {
      final topicMatches =
          selectedTopic == 'All Topics' || item.topic == selectedTopic;
      return topicMatches &&
          item.tab == selectedTab &&
          (query.isEmpty ||
              item.title.toLowerCase().contains(query) ||
              item.meta.toLowerCase().contains(query) ||
              item.topic.toLowerCase().contains(query));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final l10n = AppLocalizations.of(context)!;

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
            onPressed: () => const NotificationsRouteData().push<void>(context),
          ),
        ],
      ),
      body: ColoredBox(
        color: tokens.bgPrimary,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                color: tokens.borderAccent.withValues(alpha: 0.1),
                child: Row(
                  children: [
                    Icon(Icons.info_outline_rounded, size: 14, color: tokens.borderAccent),
                    const SizedBox(width: 8),
                    Text(
                      'SHOWCASE ONLY: Using static demo data',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: tokens.borderAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: ExploreSearchSection(
                onSearchChanged: (val) => setState(() => _searchQuery = val),
              ),
            ),
            SliverToBoxAdapter(
              child: ExploreTopicFiltersSection(
                selectedTopicIndex: _selectedTopicIndex,
                onTopicSelected: (i) => setState(() => _selectedTopicIndex = i),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: theme.spacing.s6)),
            SliverPersistentHeader(
              pinned: true,
              delegate: ExploreCategoryTabsDelegate(
                backgroundColor: tokens.bgPrimary,
                tabs: ExploreData.tabs
                    .map((t) => ExploreData.getTabLabel(context, t))
                    .toList(),
                selectedIndex: _selectedTabIndex,
                onSelected: (i) => setState(() => _selectedTabIndex = i),
              ),
            ),
            ExploreGrid(
              items: _filteredItems,
              searchQuery: _searchQuery,
              onClearFilters: () => setState(() {
                _searchQuery = '';
                _selectedTopicIndex = 0;
                _selectedTabIndex = 0;
              }),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}
