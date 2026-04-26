import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';

abstract interface class AnalyticsService {
  Future<void> logEvent(String name, {Map<String, Object>? parameters});

  Future<void> setUserId(String? userId);

  Future<void> setDefaultParameters(Map<String, Object> parameters);
}

class FirebaseAnalyticsService implements AnalyticsService {
  FirebaseAnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) {
    return _analytics.logEvent(name: name, parameters: parameters);
  }

  @override
  Future<void> setDefaultParameters(Map<String, Object> parameters) {
    return _analytics.setDefaultEventParameters(parameters);
  }

  @override
  Future<void> setUserId(String? userId) {
    return _analytics.setUserId(id: userId);
  }
}

class NoopAnalyticsService implements AnalyticsService {
  const NoopAnalyticsService();

  @override
  Future<void> logEvent(String name, {Map<String, Object>? parameters}) async {}

  @override
  Future<void> setDefaultParameters(Map<String, Object> parameters) async {}

  @override
  Future<void> setUserId(String? userId) async {}
}

AnalyticsService createAnalyticsService(AppConfig config) {
  if (!config.enableAnalytics || Firebase.apps.isEmpty || kIsWeb) {
    return const NoopAnalyticsService();
  }

  return FirebaseAnalyticsService(FirebaseAnalytics.instance);
}
