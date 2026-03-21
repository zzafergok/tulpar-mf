import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class AppPreferences {
  String? get localeCode;
  ThemeMode get themeMode;
  String? get accessToken;
  String? get refreshToken;
  bool? getBool(String key);
  String? getString(String key);

  Future<void> setAccessToken(String? value);
  Future<void> setRefreshToken(String? value);
  Future<void> setBool(String key, bool value);
  Future<void> setLocaleCode(String? value);
  Future<void> setThemeMode(ThemeMode themeMode);
  Future<void> setString(String key, String value);
  Future<void> remove(String key);
}

class SharedPreferencesAppPreferences implements AppPreferences {
  SharedPreferencesAppPreferences(this._preferences);

  static const _localeCodeKey = 'app.localeCode';
  static const _themeModeKey = 'app.themeMode';
  static const _accessTokenKey = 'app.accessToken';
  static const _refreshTokenKey = 'app.refreshToken';

  final SharedPreferences _preferences;

  @override
  String? get localeCode => _preferences.getString(_localeCodeKey);

  @override
  String? get accessToken => _preferences.getString(_accessTokenKey);

  @override
  String? get refreshToken => _preferences.getString(_refreshTokenKey);

  @override
  ThemeMode get themeMode {
    final rawValue = _preferences.getString(_themeModeKey);
    return switch (rawValue) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  @override
  bool? getBool(String key) => _preferences.getBool(key);

  @override
  String? getString(String key) => _preferences.getString(key);

  @override
  Future<void> setBool(String key, bool value) async {
    await _preferences.setBool(key, value);
  }

  @override
  Future<void> setLocaleCode(String? value) async {
    if (value == null || value.isEmpty) {
      await _preferences.remove(_localeCodeKey);
      return;
    }

    await _preferences.setString(_localeCodeKey, value);
  }

  @override
  Future<void> setAccessToken(String? value) async {
    if (value == null || value.isEmpty) {
      await _preferences.remove(_accessTokenKey);
      return;
    }
    await _preferences.setString(_accessTokenKey, value);
  }

  @override
  Future<void> setRefreshToken(String? value) async {
    if (value == null || value.isEmpty) {
      await _preferences.remove(_refreshTokenKey);
      return;
    }
    await _preferences.setString(_refreshTokenKey, value);
  }

  @override
  Future<void> setThemeMode(ThemeMode themeMode) async {
    final value = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await _preferences.setString(_themeModeKey, value);
  }

  @override
  Future<void> setString(String key, String value) async {
    await _preferences.setString(key, value);
  }

  @override
  Future<void> remove(String key) async {
    await _preferences.remove(key);
  }
}

final appPreferencesProvider = Provider<AppPreferences>(
  (_) => throw UnimplementedError('AppPreferences must be overridden.'),
);
