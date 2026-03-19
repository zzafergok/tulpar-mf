import 'package:dio/dio.dart';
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

  testWidgets('app launches and opens sample items tab', (tester) async {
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

    expect(find.text('Architecture Overview'), findsWidgets);

    await tester.tap(find.text('Sample Items'));
    await tester.pumpAndSettle();

    expect(find.text('Sample Items'), findsWidgets);
  });
}
