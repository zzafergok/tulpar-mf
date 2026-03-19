import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RoutePaths {
  static const overview = '/';
  static const sampleItems = '/sample-items';
  static const settings = '/settings';
}

sealed class AppRouteInfo {
  const AppRouteInfo();

  String get location;

  void go(BuildContext context) => context.go(location);
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);
}

class OverviewRoute extends AppRouteInfo {
  const OverviewRoute();

  @override
  String get location => RoutePaths.overview;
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
