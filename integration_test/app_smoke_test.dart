import 'package:dio/dio.dart';
import 'package:flutter_template/app/app.dart';
import 'package:flutter_template/app/shell/app_shell.dart';
import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';
import 'package:flutter_template/core/logging/app_logger.dart';
import 'package:flutter_template/core/logging/error_reporter.dart';
import 'package:flutter_template/core/logging/logging_providers.dart';
import 'package:flutter_template/core/network/api_client.dart';
import 'package:flutter_template/core/network/network_providers.dart';
import 'package:flutter_template/core/storage/app_preferences.dart';
import 'package:flutter_template/core/widgets/index.dart';
import 'package:flutter_template/features/home/presentation/screens/auth_screen.dart';
import 'package:flutter_template/features/home/presentation/screens/home_screen.dart';
import 'package:flutter_template/features/home/presentation/screens/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import '../test/test_helpers/fakes.dart';

const _splashTitleText = 'Flutter Template';
const _authTitleText = 'Welcome to Flutter Template';
const _authPrimaryActionText = 'Continue with Google';
const _homeHeroTitleText = 'Weekly Review';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app launches, exits splash, and reaches the home shell', (
    tester,
  ) async {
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
          imageWidgetBuilderProvider.overrideWithValue(testImageWidgetBuilder),
        ],
        child: const FlutterTemplateApp(),
      ),
    );

    await tester.pump();

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text(_splashTitleText), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pumpAndSettle();

    expect(find.byType(AuthScreen), findsOneWidget);
    expect(find.text(_authTitleText), findsOneWidget);
    expect(find.text(_authPrimaryActionText), findsOneWidget);

    await tester.tap(find.text(_authPrimaryActionText));
    await tester.pumpAndSettle();

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text(_homeHeroTitleText), findsOneWidget);
  });
}
