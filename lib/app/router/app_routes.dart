import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoutePaths {
  static const home = '/';
  static const explore = '/explore';
  static const sampleItems = '/sample-items';
  static const componentExplorer = '/component-explorer';
  static const saved = '/saved';
  static const profile = '/profile';
  static const detail = '/detail';
  static const notifications = '/notifications';
  static const settings = '/settings';
  static const onboarding = '/onboarding';
  static const auth = '/auth';
  static const taskFeed = '/tasks';
  static const searchResults = '/search-results';
  static const splash = '/splash';
}

sealed class AppRouteInfo {
  const AppRouteInfo();

  String get location;

  void go(BuildContext context) => context.go(location);
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);
}

class HomeRoute extends AppRouteInfo {
  const HomeRoute();

  @override
  String get location => RoutePaths.home;
}

class ExploreRoute extends AppRouteInfo {
  const ExploreRoute();

  @override
  String get location => RoutePaths.explore;
}

class SampleItemsRoute extends AppRouteInfo {
  const SampleItemsRoute();

  @override
  String get location => RoutePaths.sampleItems;
}

class SettingsRoute extends AppRouteInfo {
  const SettingsRoute();

  @override
  String get location => RoutePaths.settings;
}
