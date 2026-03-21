import 'package:flutter/foundation.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'error_reporter.dart';

/// An error reporter that sends crashes and exceptions to Sentry.
class SentryErrorReporter implements ErrorReporter {
  const SentryErrorReporter({required this.dsn});

  final String dsn;

  /// Initializes the Sentry SDK. This MUST be called before creating or using
  /// instances of this reporter if [dsn] is not empty.
  static Future<void> initialise({required String dsn}) async {
    if (dsn.isEmpty) return;
    await SentryFlutter.init((options) {
      options.dsn = dsn;
    });
  }

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) async {
    try {
      await Sentry.captureException(
        error,
        stackTrace: stackTrace,
        hint: Hint.withMap({'reason': reason ?? ''}),
      );
    } catch (_) {
      // Silently swallow errors here to prevent crash-on-crash loops that
      // could happen if the reporting mechanism itself throws an exception.
    }
  }

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) async {
    try {
      await Sentry.captureException(
        details.exception,
        stackTrace: details.stack,
      );
    } catch (_) {
      // Silently swallow errors here to prevent crash-on-crash loops.
    }
  }
}
