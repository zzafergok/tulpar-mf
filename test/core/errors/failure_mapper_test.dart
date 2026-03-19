import 'package:flutter_template/core/errors/app_exception.dart';
import 'package:flutter_template/core/errors/failure_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapErrorToFailure', () {
    test('maps network exceptions', () {
      final failure = mapErrorToFailure(const NetworkException('offline'));

      expect(failure.displayMessage, 'offline');
    });

    test('maps unexpected objects', () {
      final failure = mapErrorToFailure(StateError('boom'));

      expect(failure.displayMessage, contains('boom'));
    });
  });
}
