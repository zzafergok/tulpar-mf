import 'package:flutter/material.dart';
import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';
import 'package:flutter_template/core/errors/app_exception.dart';
import 'package:flutter_template/core/errors/failure.dart';
import 'package:flutter_template/core/models/app_version_config.dart';
import 'package:flutter_template/core/services/version_service.dart';
import 'package:flutter_template/core/storage/app_preferences.dart';
import 'package:dio/dio.dart';

class FakeAppPreferences implements AppPreferences {
  FakeAppPreferences({
    this.initialLocaleCode,
    this.initialThemeMode = ThemeMode.system,
    Map<String, String>? initialValues,
    Map<String, bool>? initialBools,
  }) : _values = {...?initialValues},
       _boolValues = {...?initialBools};

  final Map<String, String> _values;
  final Map<String, bool> _boolValues;
  String? initialLocaleCode;
  ThemeMode initialThemeMode;

  @override
  String? get localeCode => _values['locale'] ?? initialLocaleCode;

  @override
  ThemeMode get themeMode {
    final value = _values['theme'];
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => initialThemeMode,
    };
  }

  @override
  String? get accessToken => _values['accessToken'];

  @override
  String? get refreshToken => _values['refreshToken'];

  @override
  bool? getBool(String key) => _boolValues[key];

  @override
  String? getString(String key) => _values[key];

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
    _boolValues.remove(key);
  }

  @override
  Future<void> setBool(String key, bool value) async {
    _boolValues[key] = value;
  }

  @override
  Future<void> setLocaleCode(String? value) async {
    if (value == null) {
      _values.remove('locale');
      initialLocaleCode = null;
      return;
    }
    initialLocaleCode = value;
    _values['locale'] = value;
  }

  @override
  Future<void> setAccessToken(String? value) async {
    if (value == null) {
      _values.remove('accessToken');
      return;
    }
    _values['accessToken'] = value;
  }

  @override
  Future<void> setRefreshToken(String? value) async {
    if (value == null) {
      _values.remove('refreshToken');
      return;
    }
    _values['refreshToken'] = value;
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> setThemeMode(ThemeMode themeMode) async {
    initialThemeMode = themeMode;
    _values['theme'] = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }
}

AppConfig fakeConfig() => AppConfig.forFlavor(Flavor.development);

Failure networkFailure([String message = 'Network failed']) =>
    Failure.network(message: message);

NetworkException networkException([String message = 'Network failed']) =>
    NetworkException(message);

class FakeVersionService extends VersionService {
  FakeVersionService({
    this.versionConfig,
    this.currentVersion = '1.0.0',
    String? currentVersionLabel,
  }) : _currentVersionLabel = currentVersionLabel ?? '${currentVersion}+1',
       super(Dio(), fakeConfig());

  final AppVersionConfig? versionConfig;
  final String currentVersion;
  final String _currentVersionLabel;

  @override
  Future<AppVersionConfig?> getVersionConfig() async => versionConfig;

  @override
  Future<String> getCurrentVersion() async => currentVersion;

  @override
  Future<String> getCurrentVersionLabel() async => _currentVersionLabel;
}
