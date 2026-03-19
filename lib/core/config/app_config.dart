import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flavor.dart';

class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.appName,
    required this.apiBaseUrl,
    required this.enableLogging,
    required this.useDemoData,
  });

  factory AppConfig.forFlavor(Flavor flavor) {
    return switch (flavor) {
      Flavor.development => const AppConfig(
        flavor: Flavor.development,
        appName: 'Flutter Template Dev',
        apiBaseUrl: 'https://example.dev/api',
        enableLogging: true,
        useDemoData: true,
      ),
      Flavor.staging => const AppConfig(
        flavor: Flavor.staging,
        appName: 'Flutter Template Staging',
        apiBaseUrl: 'https://example.staging/api',
        enableLogging: true,
        useDemoData: true,
      ),
      Flavor.production => const AppConfig(
        flavor: Flavor.production,
        appName: 'Flutter Template',
        apiBaseUrl: 'https://example.com/api',
        enableLogging: false,
        useDemoData: true,
      ),
    };
  }

  final Flavor flavor;
  final String appName;
  final String apiBaseUrl;
  final bool enableLogging;
  final bool useDemoData;
}

final appConfigProvider = Provider<AppConfig>(
  (_) => throw UnimplementedError('AppConfig must be overridden in bootstrap.'),
);
