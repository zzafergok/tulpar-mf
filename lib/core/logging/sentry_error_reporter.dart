import 'package:flutter/foundation.dart';

import 'error_reporter.dart';

class SentryErrorReporter implements ErrorReporter {
  const SentryErrorReporter();

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {
    // TODO(maintainers): Initialize the Sentry SDK during bootstrap and forward
    // unhandled zone errors here with the active environment, release, and
    // user/session context attached before calling `captureException`.
    throw UnimplementedError('Configure Sentry SDK integration before use.');
  }

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {
    // TODO(maintainers): Map Flutter framework errors into Sentry events and
    // attach widget library, information collector output, and fatal/non-fatal
    // severity metadata before calling `captureException` or `captureMessage`.
    throw UnimplementedError('Configure Sentry SDK integration before use.');
  }
}
