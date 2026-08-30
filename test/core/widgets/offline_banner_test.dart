import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/network/connectivity_status.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/core/widgets/feedback/offline_banner.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('AppOfflineBanner expands when status is offline', (
    tester,
  ) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: AppOfflineBanner()),
        ),
      ),
    );

    // Initial state: online
    container
        .read(networkConnectivityProvider.notifier)
        .setStatus(NetworkConnectivityStatus.offline);

    await tester.pumpAndSettle();

    expect(
      find.text('You are currently offline. Some features may be limited.'),
      findsOneWidget,
    );
  });
}
