import 'package:flutter/material.dart';
import 'package:flutter_template/core/accessibility/accessibility.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('validates minimum tap target size', () {
    expect(AppAccessibility.hasMinimumTapTarget(const Size(48, 48)), isTrue);
    expect(AppAccessibility.hasMinimumTapTarget(const Size(44, 48)), isFalse);
  });

  test('calculates contrast ratio', () {
    final ratio = AppAccessibility.contrastRatio(Colors.black, Colors.white);

    expect(ratio, closeTo(21, 0.01));
    expect(
      AppAccessibility.passesNormalTextContrast(Colors.black, Colors.white),
      isTrue,
    );
  });
}
