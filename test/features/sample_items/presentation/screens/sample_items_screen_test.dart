import 'package:flutter/material.dart';
import 'package:flutter_template/core/widgets/async_view_state.dart';
import 'package:flutter_template/features/sample_items/presentation/providers/sample_items_view_state.dart';
import 'package:flutter_template/features/sample_items/presentation/screens/sample_items_screen.dart';
import 'package:flutter_template/l10n/gen/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../test_helpers/fakes.dart';

void main() {
  testWidgets('SampleItemsScreen shows loaded data', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sampleItemsViewStateProvider.overrideWithValue(
            AsyncViewState.data([sampleItem(title: 'Widget sample')]),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(body: SampleItemsScreen()),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Widget sample'), findsOneWidget);
  });
}
