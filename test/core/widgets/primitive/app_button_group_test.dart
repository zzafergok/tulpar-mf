import 'package:flutter_template/core/widgets/primitive/app_button_group.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('computeAppButtonGroupSelection', () {
    test('single mode, tap unselected item -> only that item is selected', () {
      final selection = computeAppButtonGroupSelection<String>(
        selectedValues: const {'A'},
        tappedValue: 'B',
        selectionMode: AppButtonGroupSelectionMode.single,
      );

      expect(selection, {'B'});
    });

    test('single mode, tap already selected item -> selection unchanged', () {
      final selection = computeAppButtonGroupSelection<String>(
        selectedValues: const {'A'},
        tappedValue: 'A',
        selectionMode: AppButtonGroupSelectionMode.single,
      );

      expect(selection, {'A'});
    });

    test('multiple mode, tap unselected item -> item is added', () {
      final selection = computeAppButtonGroupSelection<String>(
        selectedValues: const {'A'},
        tappedValue: 'B',
        selectionMode: AppButtonGroupSelectionMode.multiple,
      );

      expect(selection, {'A', 'B'});
    });

    test('multiple mode, tap selected item -> item is removed', () {
      final selection = computeAppButtonGroupSelection<String>(
        selectedValues: const {'A', 'B'},
        tappedValue: 'B',
        selectionMode: AppButtonGroupSelectionMode.multiple,
      );

      expect(selection, {'A'});
    });

    test('multiple mode, tap all items -> all items selected', () {
      var selection = <int>{};
      for (final value in [1, 2, 3]) {
        selection = computeAppButtonGroupSelection<int>(
          selectedValues: selection,
          tappedValue: value,
          selectionMode: AppButtonGroupSelectionMode.multiple,
        );
      }

      expect(selection, {1, 2, 3});
    });

    test('multiple mode, deselect all -> empty set returned', () {
      var selection = <int>{1, 2, 3};
      for (final value in [1, 2, 3]) {
        selection = computeAppButtonGroupSelection<int>(
          selectedValues: selection,
          tappedValue: value,
          selectionMode: AppButtonGroupSelectionMode.multiple,
        );
      }

      expect(selection, isEmpty);
    });
  });
}
