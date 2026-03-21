import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/core/widgets/primitive/app_badge.dart';

void main() {
  group('AppBadge', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: Center(child: child)),
      );
    }

    testWidgets('AppBadge.count renders the count as a string', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const AppBadge.count(count: 42),
        ),
      );

      expect(find.text('42'), findsOneWidget);
    });

    testWidgets('AppBadge.dot renders a small circular Container without text', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const AppBadge.dot(),
        ),
      );

      expect(find.byType(Container), findsOneWidget);
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('AppBadge with a label renders the label in uppercase', (tester) async {
      await tester.pumpWidget(
        buildTestableWidget(
          const AppBadge(label: 'new'),
        ),
      );

      expect(find.text('NEW'), findsOneWidget);
    });
  });
}
