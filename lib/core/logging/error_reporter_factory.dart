import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';

import 'error_reporter.dart';
import 'sentry_error_reporter.dart';

const String sentryDsn = String.fromEnvironment('SENTRY_DSN');
/// Creates and initialises an appropriate [ErrorReporter] based on the current
/// app flavor and environment configuration.
Future<ErrorReporter> createAndInitialiseErrorReporter(AppConfig config) async {
  final reporter = createErrorReporter(config);

  if (config.flavor != Flavor.development && sentryDsn.isNotEmpty) {
    // Only initialise Sentry if we are not in development and have a valid DSN.
    // This prevents the SDK from starting up unnecessarily.
    await SentryErrorReporter.initialise(dsn: sentryDsn);
  }

  return reporter;
}

/// Creates an appropriate [ErrorReporter] based on the current app flavor.
///
/// Returns [NoopErrorReporter] for the development flavor, and
/// [SentryErrorReporter] for staging and production flavors.
ErrorReporter createErrorReporter(AppConfig config) {
  if (config.flavor == Flavor.development) {
    return const NoopErrorReporter();
  }

  return const SentryErrorReporter(dsn: sentryDsn);
}
