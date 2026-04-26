import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_template/core/config/app_config.dart';

import 'error_reporter.dart';

/// Creates and initialises the app's error reporting pipeline.
///
/// The template stays safe before Firebase is configured. Adopting apps can
/// enable Crashlytics with Firebase config plus `enableCrashReporting`.
Future<ErrorReporter> createAndInitialiseErrorReporter(AppConfig config) async {
  final reporters = <ErrorReporter>[];

  if (config.enableCrashReporting && Firebase.apps.isNotEmpty && !kIsWeb) {
    await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    reporters.add(
      FirebaseCrashlyticsErrorReporter(FirebaseCrashlytics.instance),
    );
  }

  if (reporters.isEmpty) return const NoopErrorReporter();
  if (reporters.length == 1) return reporters.single;
  return CompositeErrorReporter(reporters);
}

/// Creates the app's synchronous fallback reporter.
ErrorReporter createErrorReporter(AppConfig _) {
  return const NoopErrorReporter();
}

class FirebaseCrashlyticsErrorReporter implements ErrorReporter {
  const FirebaseCrashlyticsErrorReporter(this._crashlytics);

  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> recordError(
    Object error,
    StackTrace stackTrace, {
    String? reason,
  }) {
    return _crashlytics.recordError(error, stackTrace, reason: reason);
  }

  @override
  Future<void> recordFlutterError(FlutterErrorDetails details) {
    return _crashlytics.recordFlutterFatalError(details);
  }
}
