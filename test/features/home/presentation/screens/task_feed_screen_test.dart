import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/features/home/presentation/screens/task_feed_screen.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> pumpScreen(WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.dark,
          home: const TaskFeedScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();
  }

  testWidgets('badge appears when quick filter is active', (tester) async {
    await pumpScreen(tester);

    expect(find.byKey(const Key('task-filter-badge')), findsNothing);

    await tester.tap(find.text('Completed'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('task-filter-badge')), findsOneWidget);
  });

  testWidgets('reset clears active filter badge', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.byIcon(Icons.filter_list_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('High'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Apply Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply Filters'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('task-filter-badge')), findsOneWidget);

    await tester.tap(find.byIcon(Icons.filter_list_rounded));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Reset'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('task-filter-badge')), findsNothing);
  });

  testWidgets('bottom sheet renders wrap chip selections', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.byIcon(Icons.filter_list_rounded));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const Key('theme-aware-bottom-sheet-shell')),
      findsOneWidget,
    );
    expect(find.text('All Priorities'), findsOneWidget);
    expect(find.text('Not Started'), findsOneWidget);
    expect(find.text('Evening'), findsOneWidget);

    await tester.tap(find.text('High'));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.check_rounded), findsWidgets);
  });

  testWidgets('apply filters updates visible task list', (tester) async {
    await pumpScreen(tester);

    await tester.tap(find.byIcon(Icons.filter_list_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Evening'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Apply Filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply Filters'));
    await tester.pumpAndSettle();

    expect(find.text('Review Components'), findsOneWidget);
    expect(find.text('Sync with Engineers'), findsNothing);
  });

  testWidgets('add task sheet disables CTA until title is entered', (
    tester,
  ) async {
    await pumpScreen(tester);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const Key('theme-aware-bottom-sheet-shell')),
      findsOneWidget,
    );
    expect(find.text('Add New Task'), findsOneWidget);
    expect(find.text('Add Task'), findsOneWidget);

    await tester.tap(find.text('Add Task'));
    await tester.pumpAndSettle();

    expect(find.text('Add New Task'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Plan weekly review');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Task'));
    await tester.pumpAndSettle();

    expect(find.text('Add New Task'), findsNothing);
  });
}
