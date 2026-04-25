import 'package:flutter_template/core/config/app_config.dart';

import 'error_reporter.dart';

/// Creates and initialises the app's no-op [ErrorReporter].
Future<ErrorReporter> createAndInitialiseErrorReporter(AppConfig _) async {
  return const NoopErrorReporter();
}

/// Creates the app's no-op [ErrorReporter].
ErrorReporter createErrorReporter(AppConfig _) {
  return const NoopErrorReporter();
}
