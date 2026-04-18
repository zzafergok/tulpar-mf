import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/core/widgets/primitive/app_chip.dart';

void main() {
  group('AppChip', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: Center(child: child)),
      );
    }

    testWidgets('Renders label text', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppChip(label: 'Design')),
      );

      expect(find.text('Design'), findsOneWidget);
    });

    testWidgets('Calls onTap when tapped', (tester) async {
      int count = 0;
      await tester.pumpWidget(
        buildTestableWidget(AppChip(label: 'Select', onTap: () => count++)),
      );

      await tester.tap(find.byType(AppChip));
      await tester.pump();

      expect(count, 1);
    });

    testWidgets('Does not throw when onTap is null and tapped', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(const AppChip(label: 'Fixed', onTap: null)),
      );

      await tester.tap(find.byType(AppChip));
      await tester.pump();

      // No exception expected
    });

    testWidgets(
      'isSelected: true and isSelected: false produce visually different AnimatedContainer decorations',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            Column(
              children: [
                const AppChip(label: 'Selected', isSelected: true),
                const AppChip(label: 'Unselected', isSelected: false),
              ],
            ),
          ),
        );

        final containers = tester.widgetList<AnimatedContainer>(
          find.byType(AnimatedContainer),
        );
        final selectedDeco = containers.first.decoration as BoxDecoration;
        final unselectedDeco = containers.last.decoration as BoxDecoration;

        expect(selectedDeco.color, isNot(unselectedDeco.color));
      },
    );
  });
}
