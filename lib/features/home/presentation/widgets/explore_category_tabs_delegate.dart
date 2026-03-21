import 'package:flutter/material.dart';
import '../../../../core/widgets/index.dart';

/// A delegate for the persistent category tabs in the explore screen.
class ExploreCategoryTabsDelegate extends SliverPersistentHeaderDelegate {
  ExploreCategoryTabsDelegate({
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
  bool shouldRebuild(covariant ExploreCategoryTabsDelegate oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.tabs.length != tabs.length;
  }
}
