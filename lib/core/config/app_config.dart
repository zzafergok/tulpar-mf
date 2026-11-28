import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flavor.dart';

/// Uygulama genelinde environment ve compile-time flag'leri taşır.
///
/// Network, Firebase, logging ve debug-only araçlar aynı merkezden okunur.
class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.versionConfigUrl,
    required this.enableLogging,
    required this.enableAnalytics,
    required this.enableCrashReporting,
    required this.useDemoData,
    required this.showExplorer,
    this.useFirebaseEmulator = false,
    this.firebaseEmulatorHost = '127.0.0.1',
  });

  factory AppConfig.forFlavor(Flavor flavor) {
    const apiBaseUrlOverride = String.fromEnvironment('API_BASE_URL');
    const versionConfigUrlOverride = String.fromEnvironment(
      'VERSION_CONFIG_URL',
    );
    const enableAnalyticsOverride = bool.fromEnvironment('ENABLE_ANALYTICS');
    const enableCrashReportingOverride = bool.fromEnvironment(
      'ENABLE_CRASH_REPORTING',
    );
    const useFirebaseEmulatorOverride = bool.fromEnvironment(
      'USE_FIREBASE_EMULATOR',
    );
    const firebaseEmulatorHostOverride = String.fromEnvironment(
      'FIREBASE_EMULATOR_HOST',
      defaultValue: '127.0.0.1',
    );

    return AppConfig(
      flavor: flavor,
      apiBaseUrl: apiBaseUrlOverride.isNotEmpty
          ? apiBaseUrlOverride
          : switch (flavor) {
              Flavor.development => 'https://dev.api.local',
              Flavor.staging => 'https://staging.api.local',
              Flavor.production => 'https://api.local',
            },
      versionConfigUrl: versionConfigUrlOverride.isNotEmpty
          ? versionConfigUrlOverride
          : switch (flavor) {
              Flavor.development => '',
              Flavor.staging => '',
              Flavor.production => '',
            },
      enableLogging: flavor != Flavor.production,
      enableAnalytics: flavor == Flavor.production || enableAnalyticsOverride,
      enableCrashReporting:
          flavor == Flavor.production || enableCrashReportingOverride,
      useDemoData: flavor == Flavor.development,
      showExplorer: flavor != Flavor.production && kDebugMode,
      useFirebaseEmulator:
          flavor != Flavor.production && useFirebaseEmulatorOverride,
      firebaseEmulatorHost: firebaseEmulatorHostOverride.isNotEmpty
          ? firebaseEmulatorHostOverride
          : '127.0.0.1',
    );
  }

  final Flavor flavor;
  final String apiBaseUrl;
  final String versionConfigUrl;
  final bool enableLogging;
  final bool enableAnalytics;
  final bool enableCrashReporting;
  final bool useDemoData;
  final bool showExplorer;
  final bool useFirebaseEmulator;
  final String firebaseEmulatorHost;
}

final appConfigProvider = Provider<AppConfig>(
  (_) => throw UnimplementedError(
    'appConfigProvider must be overridden in bootstrap. '
    'Use: appConfigProvider.overrideWithValue(config)',
  ),
);
