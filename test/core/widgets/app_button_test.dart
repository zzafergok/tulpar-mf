import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_template/core/theme/app_theme.dart';
import 'package:flutter_template/core/widgets/primitive/app_button.dart';

void main() {
  group('AppButton', () {
    Widget buildTestableWidget(Widget child) {
      return MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(body: Center(child: child)),
      );
    }

    testWidgets('AppButton.primary renders its child label correctly', (
      tester,
    ) async {
      await tester.pumpWidget(
        buildTestableWidget(
          AppButton.primary(onPressed: () {}, child: const Text('Click Me')),
        ),
      );

      expect(find.text('Click Me'), findsOneWidget);
    });

    testWidgets('AppButton.primary calls onPressed exactly once when tapped', (
      tester,
    ) async {
      var count = 0;
      await tester.pumpWidget(
        buildTestableWidget(
          AppButton.primary(onPressed: () => count++, child: const Text('Tap')),
        ),
      );

      await tester.tap(find.byType(AppButton));
      await tester.pump();

      expect(count, 1);
    });

    testWidgets(
      'AppButton.primary with onPressed: null does not trigger any callback when tapped',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            const AppButton.primary(onPressed: null, child: Text('Disabled')),
          ),
        );

        await tester.tap(find.byType(AppButton));
        await tester.pump();

        // No exception and no action expected
      },
    );

    testWidgets(
      'AppButton with isLoading: true shows a CircularProgressIndicator and does not show the child',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            AppButton.primary(
              onPressed: () {},
              isLoading: true,
              child: const Text('Loading'),
            ),
          ),
        );

        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        expect(find.text('Loading'), findsNothing);
      },
    );

    testWidgets(
      'AppButton.secondary, .ghost, and .icon render without throwing',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            Column(
              children: [
                AppButton.secondary(
                  onPressed: () {},
                  child: const Text('Secondary'),
                ),
                AppButton.ghost(onPressed: () {}, child: const Text('Ghost')),
                AppButton.icon(
                  onPressed: () {},
                  child: const Icon(LucideIcons.plus),
                ),
              ],
            ),
          ),
        );

        expect(find.text('Secondary'), findsOneWidget);
        expect(find.text('Ghost'), findsOneWidget);
        expect(find.byIcon(LucideIcons.plus), findsOneWidget);
      },
    );

    testWidgets(
      'Press animation: the widget transform changes on pointer down',
      (tester) async {
        await tester.pumpWidget(
          buildTestableWidget(
            AppButton.primary(onPressed: () {}, child: const Text('Animate')),
          ),
        );

        final animatedContainerFinder = find.byType(AnimatedContainer);
        expect(animatedContainerFinder, findsOneWidget);

        final center = tester.getCenter(find.byType(AppButton));
        await tester.startGesture(center);
        await tester.pump();

        final container = tester.widget<AnimatedContainer>(
          animatedContainerFinder,
        );
        expect(container.transform, isNot(Matrix4.identity()));
      },
    );
  });
}
