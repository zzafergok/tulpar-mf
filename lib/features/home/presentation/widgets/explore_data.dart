import 'package:flutter/material.dart';
import '../../../../l10n/gen/app_localizations.dart';
import './explore_item.dart';

/// Static data for the explore screen.
class ExploreData {
  static const topics = [
    'All Topics',
    'Modern UI',
    'Flutter Tips',
    'Design Trends',
  ];

  static const tabs = ['Active', 'Finished', 'Personal', 'Work'];

  static List<ExploreItem> getItems() => const [
        ExploreItem(
          title: 'Mastering Glassmorphism',
          meta: 'Tutorial • 12m',
          topic: 'Modern UI',
          tab: 'Active',
          imageSeed: 'glassmorphism',
          isLive: true,
        ),
        ExploreItem(
          title: 'Top 5 Animation Libs',
          meta: 'Resources • 8m',
          topic: 'Flutter Tips',
          tab: 'Active',
          imageSeed: 'animation',
        ),
        ExploreItem(
          title: 'Minimalism vs. Brutalism',
          meta: 'Analysis • 15m',
          topic: 'Design Trends',
          tab: 'Finished',
          imageSeed: 'brutalism',
        ),
        ExploreItem(
          title: 'AI Reshaping Workflows',
          meta: 'AI • 10m',
          topic: 'Design Trends',
          tab: 'Work',
          imageSeed: 'workflows',
          isLive: true,
        ),
        ExploreItem(
          title: 'Flutter 2026 Roadmap',
          meta: 'Updates • 5m',
          topic: 'Flutter Tips',
          tab: 'Personal',
          imageSeed: 'roadmap',
        ),
        ExploreItem(
          title: 'Obsidian UI Mastery',
          meta: 'Design • 20m',
          topic: 'Modern UI',
          tab: 'Work',
          imageSeed: 'obsidian',
        ),
        ExploreItem(
          title: 'State Management Patterns',
          meta: 'Tutorial • 14m',
          topic: 'Flutter Tips',
          tab: 'Finished',
          imageSeed: 'state',
        ),
        ExploreItem(
          title: 'Building Better Design Systems',
          meta: 'Framework • 11m',
          topic: 'Modern UI',
          tab: 'Personal',
          imageSeed: 'systems',
          isLive: true,
        ),
      ];

  static String getTopicLabel(BuildContext context, String topic) {
    final l10n = AppLocalizations.of(context)!;
    return switch (topic) {
      'All Topics' => l10n.exploreTopicAll,
      'Modern UI' => l10n.exploreTopicModernUi,
      'Flutter Tips' => l10n.exploreTopicFlutterTips,
      'Design Trends' => l10n.exploreTopicDesignTrends,
      _ => topic,
    };
  }

  static String getTabLabel(BuildContext context, String tab) {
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
