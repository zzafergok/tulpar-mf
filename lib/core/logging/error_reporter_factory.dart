import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';

import 'error_reporter.dart';
import 'sentry_error_reporter.dart';

const String sentryDsn = String.fromEnvironment('SENTRY_DSN');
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
