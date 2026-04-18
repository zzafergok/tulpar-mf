import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/core/widgets/primitive/app_text_field.dart';

void main() {
  group('AppTextField', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: Padding(padding: const EdgeInsets.all(16), child: child),
        ),
      );
    }

    testWidgets('Renders hint text when value is empty', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppTextField(hintText: 'Enter name')),
      );

      expect(find.text('Enter name'), findsOneWidget);
    });

    testWidgets('Calls onChanged with the correct value when text is entered', (
      tester,
    ) async {
      String changedValue = '';
      await tester.pumpWidget(
        buildTestableWidget(AppTextField(onChanged: (v) => changedValue = v)),
      );

      await tester.enterText(find.byType(TextField), 'Hello');
      expect(changedValue, 'Hello');
    });

    testWidgets('Does not call onChanged when enabled is false', (
      tester,
    ) async {
      String changedValue = '';
      await tester.pumpWidget(
        buildTestableWidget(
          AppTextField(onChanged: (v) => changedValue = v, enabled: false),
        ),
      );

      await tester.enterText(find.byType(TextField), 'Hello');
      expect(changedValue, '');
    });

    testWidgets('Renders errorText below the field when provided', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppTextField(errorText: 'Required field')),
      );

      expect(find.text('Required field'), findsOneWidget);
    });

    testWidgets(
      'AppTextField.search shows the clear icon button when the field has text and enableClearAction is true',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            const AppTextField.search(
              value: 'Searching',
              enableClearAction: true,
            ),
          ),
        );

        expect(find.byIcon(Icons.close_rounded), findsOneWidget);
      },
    );

    testWidgets(
      'Clear button calls onChanged with an empty string when tapped',
      (tester) async {
        String changedValue = 'initial';
        await tester.pumpWidget(
          buildTestableWidget(
            AppTextField.search(
              value: 'Searching',
              enableClearAction: true,
              onChanged: (v) => changedValue = v,
            ),
          ),
        );

        await tester.tap(find.byIcon(Icons.close_rounded));
        await tester.pump();

        expect(changedValue, '');
      },
    );

    testWidgets(
      'label is rendered above the field when provided and isSearch is false',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            const AppTextField(label: 'Username', isSearch: false),
          ),
        );

        expect(find.text('Username'), findsOneWidget);
      },
    );
  });
}
