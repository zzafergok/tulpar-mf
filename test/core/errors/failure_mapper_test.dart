import 'package:flutter_template/core/errors/app_exception.dart';
import 'package:flutter_template/core/errors/failure.dart';
import 'package:flutter_template/core/errors/failure_exception.dart';
import 'package:flutter_template/core/errors/failure_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mapErrorToFailure', () {
    test('should map FailureException to its failure', () {
      const failure = Failure.server(message: 'Server error');
      final error = FailureException(failure);

      final result = mapErrorToFailure(error);

      expect(result, failure);
    });

    test('should map NetworkException to Failure.network', () {
      const error = NetworkException('No internet');

      final result = mapErrorToFailure(error);

      result.when(
        server: (_, __) => fail('Should be network'),
        network: (message) => expect(message, 'No internet'),
        cache: (_) => fail('Should be network'),
        validation: (_) => fail('Should be network'),
        unexpected: (_) => fail('Should be network'),
      );
    });

    test('should map ServerException to Failure.server', () {
      const error = ServerException('Internal Error', statusCode: 500);

      final result = mapErrorToFailure(error);

      result.when(
        server: (message, statusCode) {
          expect(message, 'Internal Error');
          expect(statusCode, 500);
        },
        network: (_) => fail('Should be server'),
        cache: (_) => fail('Should be server'),
        validation: (_) => fail('Should be server'),
        unexpected: (_) => fail('Should be server'),
      );
    });

    test('should map unknown error to Failure.unexpected with toString()', () {
      final error = Exception('Random error');

      final result = mapErrorToFailure(error);

      result.when(
        server: (_, __) => fail('Should be unexpected'),
        network: (_) => fail('Should be unexpected'),
        cache: (_) => fail('Should be unexpected'),
        validation: (_) => fail('Should be unexpected'),
        unexpected: (message) => expect(message, contains('Random error')),
      );
    });
  });
}
