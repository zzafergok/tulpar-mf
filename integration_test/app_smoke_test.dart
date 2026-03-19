import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_template/app/app.dart';
import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';
import 'package:flutter_template/core/logging/app_logger.dart';
import 'package:flutter_template/core/logging/error_reporter.dart';
import 'package:flutter_template/core/logging/logging_providers.dart';
import 'package:flutter_template/core/network/api_client.dart';
import 'package:flutter_template/core/network/network_providers.dart';
import 'package:flutter_template/core/storage/app_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/test_helpers/fakes.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app launches and mobile shell navigation works', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appConfigProvider.overrideWithValue(
            AppConfig.forFlavor(Flavor.development),
          ),
          appPreferencesProvider.overrideWithValue(FakeAppPreferences()),
          appLoggerProvider.overrideWithValue(const NoopAppLogger()),
          errorReporterProvider.overrideWithValue(const NoopErrorReporter()),
          apiClientProvider.overrideWithValue(ApiClient(Dio())),
          dioProvider.overrideWithValue(Dio()),
        ],
        child: const FlutterTemplateApp(),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.byKey(const Key('shell-bottom-nav')), findsOneWidget);
    expect(find.byIcon(Icons.shopping_bag_outlined), findsNothing);
    expect(find.byKey(const Key('shell-menu-button')), findsNothing);
    expect(find.byKey(const Key('shell-drawer')), findsNothing);

    await tester.tap(find.byKey(const Key('nav-collection')));
    await tester.pumpAndSettle();

    expect(find.text('Collection'), findsWidgets);

    await tester.tap(find.byKey(const Key('nav-settings')));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsWidgets);

    await tester.tap(find.byKey(const Key('nav-home')));
    await tester.pumpAndSettle();

    expect(
      find.text('Modern Architecture for Serious Products'),
      findsOneWidget,
    );
  });
}
