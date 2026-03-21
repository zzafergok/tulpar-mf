// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_route_data.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $splashRouteData,
  $authRouteData,
  $onboardingRouteData,
  $detailRouteData,
  $settingsRouteData,
  $notificationsRouteData,
  $searchResultsRouteData,
  $appShellRouteData,
];

RouteBase get $splashRouteData =>
    GoRouteData.$route(path: '/splash', factory: $SplashRouteData._fromState);

mixin $SplashRouteData on GoRouteData {
  static SplashRouteData _fromState(GoRouterState state) =>
      const SplashRouteData();

  @override
  String get location => GoRouteData.$location('/splash');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $authRouteData =>
    GoRouteData.$route(path: '/auth', factory: $AuthRouteData._fromState);

mixin $AuthRouteData on GoRouteData {
  static AuthRouteData _fromState(GoRouterState state) => const AuthRouteData();

  @override
  String get location => GoRouteData.$location('/auth');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $onboardingRouteData => GoRouteData.$route(
  path: '/onboarding',
  factory: $OnboardingRouteData._fromState,
);

mixin $OnboardingRouteData on GoRouteData {
  static OnboardingRouteData _fromState(GoRouterState state) =>
      const OnboardingRouteData();

  @override
  String get location => GoRouteData.$location('/onboarding');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $detailRouteData => GoRouteData.$route(
  path: '/detail/:taskId',
  factory: $DetailRouteData._fromState,
);

mixin $DetailRouteData on GoRouteData {
  static DetailRouteData _fromState(GoRouterState state) =>
      DetailRouteData(taskId: state.pathParameters['taskId']!);

  DetailRouteData get _self => this as DetailRouteData;

  @override
  String get location =>
      GoRouteData.$location('/detail/${Uri.encodeComponent(_self.taskId)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $settingsRouteData => GoRouteData.$route(
  path: '/settings',
  factory: $SettingsRouteData._fromState,
);

mixin $SettingsRouteData on GoRouteData {
  static SettingsRouteData _fromState(GoRouterState state) =>
      const SettingsRouteData();

  @override
  String get location => GoRouteData.$location('/settings');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $notificationsRouteData => GoRouteData.$route(
  path: '/notifications',
  factory: $NotificationsRouteData._fromState,
);

mixin $NotificationsRouteData on GoRouteData {
  static NotificationsRouteData _fromState(GoRouterState state) =>
      const NotificationsRouteData();

  @override
  String get location => GoRouteData.$location('/notifications');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $searchResultsRouteData => GoRouteData.$route(
  path: '/search-results',
  factory: $SearchResultsRouteData._fromState,
);

mixin $SearchResultsRouteData on GoRouteData {
  static SearchResultsRouteData _fromState(GoRouterState state) =>
      SearchResultsRouteData(query: state.uri.queryParameters['query']!);

  SearchResultsRouteData get _self => this as SearchResultsRouteData;

  @override
  String get location => GoRouteData.$location(
    '/search-results',
    queryParams: {'query': _self.query},
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $appShellRouteData => ShellRouteData.$route(
  factory: $AppShellRouteDataExtension._fromState,
  routes: [
    GoRouteData.$route(path: '/', factory: $HomeRouteData._fromState),
    GoRouteData.$route(path: '/explore', factory: $ExploreRouteData._fromState),
    GoRouteData.$route(path: '/tasks', factory: $TaskFeedRouteData._fromState),
    GoRouteData.$route(
      path: '/sample-items',
      factory: $SampleItemsRouteData._fromState,
    ),
    GoRouteData.$route(path: '/profile', factory: $ProfileRouteData._fromState),
    GoRouteData.$route(
      path: '/component-explorer',
      factory: $ComponentExplorerRouteData._fromState,
    ),
  ],
);

extension $AppShellRouteDataExtension on AppShellRouteData {
  static AppShellRouteData _fromState(GoRouterState state) =>
      const AppShellRouteData();
}

mixin $HomeRouteData on GoRouteData {
  static HomeRouteData _fromState(GoRouterState state) => const HomeRouteData();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ExploreRouteData on GoRouteData {
  static ExploreRouteData _fromState(GoRouterState state) =>
      const ExploreRouteData();

  @override
  String get location => GoRouteData.$location('/explore');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $TaskFeedRouteData on GoRouteData {
  static TaskFeedRouteData _fromState(GoRouterState state) =>
      const TaskFeedRouteData();

  @override
  String get location => GoRouteData.$location('/tasks');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $SampleItemsRouteData on GoRouteData {
  static SampleItemsRouteData _fromState(GoRouterState state) =>
      const SampleItemsRouteData();

  @override
  String get location => GoRouteData.$location('/sample-items');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ProfileRouteData on GoRouteData {
  static ProfileRouteData _fromState(GoRouterState state) =>
      const ProfileRouteData();

  @override
  String get location => GoRouteData.$location('/profile');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ComponentExplorerRouteData on GoRouteData {
  static ComponentExplorerRouteData _fromState(GoRouterState state) =>
      const ComponentExplorerRouteData();

  @override
  String get location => GoRouteData.$location('/component-explorer');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
