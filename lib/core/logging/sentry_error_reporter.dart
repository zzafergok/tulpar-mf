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
    // TODO: Initialize Sentry SDK and implement before going to production.
    // See: https://docs.sentry.io/platforms/flutter/
  }

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {
    // TODO: Initialize Sentry SDK and implement before going to production.
  }
}
