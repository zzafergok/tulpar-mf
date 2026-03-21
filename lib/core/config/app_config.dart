import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'flavor.dart';

/// Uygulama genelinde environment ve compile-time flag'leri taşır.
///
/// Network, logging ve debug-only araçlar aynı merkezden okunur. Explorer
/// sekmesi yalnızca debug modda görünür, fakat diğer config alanları flavor
/// bazlı olarak bootstrap sırasında override edilir.
class AppConfig {
  const AppConfig({
    required this.flavor,
    required this.apiBaseUrl,
    required this.enableLogging,
    required this.useDemoData,
  });

  factory AppConfig.forFlavor(Flavor flavor) {
    return AppConfig(
      flavor: flavor,
      apiBaseUrl: switch (flavor) {
        Flavor.development => 'https://dev.api.local',
        Flavor.staging => 'https://staging.api.local',
        Flavor.production => 'https://api.local',
      },
      enableLogging: flavor != Flavor.production,
      useDemoData: flavor == Flavor.development,
    );
  }

  final Flavor flavor;
  final String apiBaseUrl;
  final bool enableLogging;
  final bool useDemoData;

  // Bu flag sadece debug modda true olur.
  // Release build'lerde Explorer tab tamamen gizlenir.
  static const bool showExplorer = kDebugMode;
}

final appConfigProvider = Provider<AppConfig>(
  (_) => throw UnimplementedError(
    'appConfigProvider must be overridden in bootstrap. '
    'Use: appConfigProvider.overrideWithValue(config)',
  ),
);
