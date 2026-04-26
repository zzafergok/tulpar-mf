import 'package:flutter_template/app/app.dart';
import 'package:flutter_template/core/app_state/app_startup_controller.dart';
import 'package:flutter_template/core/auth/auth_providers.dart';
import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';
import 'package:flutter_template/core/logging/error_reporter.dart';
import 'package:flutter_template/core/logging/logging_providers.dart';
import 'package:flutter_template/core/services/version_service.dart';
import 'package:flutter_template/core/storage/app_preferences.dart';
import 'package:flutter_template/features/auth/presentation/screens/login_screen.dart';
import 'package:flutter_template/features/home/presentation/screens/home_screen.dart';
import 'package:flutter_template/features/home/presentation/screens/onboarding_screen.dart';
import 'package:flutter_template/features/home/presentation/screens/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_helpers/fakes.dart';

Future<void> _pumpRouter(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
}

void main() {
  testWidgets('router gates splash, onboarding, auth, and home in order', (
    tester,
  ) async {
    final authGateway = FakeAuthGateway();
    final container = ProviderContainer(
      overrides: [
        appConfigProvider.overrideWithValue(
          AppConfig.forFlavor(Flavor.development),
        ),
        appPreferencesProvider.overrideWithValue(
          FakeAppPreferences(initialLocaleCode: 'en'),
        ),
        errorReporterProvider.overrideWithValue(const NoopErrorReporter()),
        versionServiceProvider.overrideWithValue(FakeVersionService()),
        authGatewayProvider.overrideWithValue(authGateway),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(authGateway.close);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const FlutterTemplateApp(),
      ),
    );
    await _pumpRouter(tester);

    expect(find.byType(SplashScreen), findsOneWidget);

    container
        .read(appStartupControllerProvider.notifier)
        .completeInitialCheck();
    await _pumpRouter(tester);

    expect(find.byType(OnboardingScreen), findsOneWidget);

    await container
        .read(onboardingCompletionControllerProvider.notifier)
        .complete();
    await _pumpRouter(tester);

    expect(find.byType(LoginScreen), findsOneWidget);

    await authGateway.signInWithGoogle();
    await _pumpRouter(tester);

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
