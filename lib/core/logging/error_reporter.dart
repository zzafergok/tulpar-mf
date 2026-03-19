import 'package:flutter/foundation.dart';

abstract interface class ErrorReporter {
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  });

  Future<void> recordFlutterError(FlutterErrorDetails details);
}

class NoopErrorReporter implements ErrorReporter {
  const NoopErrorReporter();

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {}

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {}
}
