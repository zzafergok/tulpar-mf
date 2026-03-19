import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_template/core/config/app_config.dart';
import 'package:flutter_template/core/config/flavor.dart';
import 'package:flutter_template/core/errors/app_exception.dart';
import 'package:flutter_template/core/errors/failure.dart';
import 'package:flutter_template/core/result/result.dart';
import 'package:flutter_template/core/storage/app_preferences.dart';
import 'package:flutter_template/features/sample_items/data/data_sources/sample_items_local_data_source.dart';
import 'package:flutter_template/features/sample_items/data/data_sources/sample_items_remote_data_source.dart';
import 'package:flutter_template/features/sample_items/data/models/sample_item_dto.dart';
import 'package:flutter_template/features/sample_items/domain/entities/sample_item.dart';
import 'package:flutter_template/features/sample_items/domain/repositories/sample_items_repository.dart';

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
  final String? initialLocaleCode;
  ThemeMode initialThemeMode;

  @override
  String? get localeCode => _values['locale'] ?? initialLocaleCode;

  @override
  ThemeMode get themeMode {
    final value = _values['theme'];
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => initialThemeMode,
    };
  }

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
      return;
    }
    _values['locale'] = value;
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> setThemeMode(ThemeMode themeMode) async {
    _values['theme'] = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }
}

class FakeSampleItemsRemoteDataSource implements SampleItemsRemoteDataSource {
  FakeSampleItemsRemoteDataSource({required this.items, this.error});

  final List<SampleItemDto> items;
  final Object? error;

  @override
  Future<List<SampleItemDto>> fetchItems({CancelToken? cancelToken}) async {
    if (error != null) {
      final value = error!;
      if (value is Exception) {
        throw value;
      }
      if (value is Error) {
        throw value;
      }
      throw Exception(value.toString());
    }
    return items;
  }
}

class FakeSampleItemsLocalDataSource implements SampleItemsLocalDataSource {
  FakeSampleItemsLocalDataSource([List<SampleItemDto>? initialItems])
    : _items = [...?initialItems];

  List<SampleItemDto> _items;

  List<SampleItemDto> get storedItems => _items;

  @override
  Future<List<SampleItemDto>> readItems() async => _items;

  @override
  Future<void> writeItems(List<SampleItemDto> items) async {
    _items = items;
  }
}

class FakeSampleItemsRepository implements SampleItemsRepository {
  FakeSampleItemsRepository(this.result);

  Result<List<SampleItem>> result;
  bool forceRefreshSeen = false;

  @override
  Future<Result<List<SampleItem>>> getItems({
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    forceRefreshSeen = forceRefresh;
    return result;
  }
}

AppConfig fakeConfig() => AppConfig.forFlavor(Flavor.development);

SampleItemDto sampleItemDto({
  String id = 'sample-1',
  String title = 'Sample item',
  String summary = 'Summary',
  bool isEnabled = true,
}) {
  return SampleItemDto(
    id: id,
    title: title,
    summary: summary,
    isEnabled: isEnabled,
    updatedAt: DateTime.parse('2026-03-19T10:00:00.000Z'),
  );
}

SampleItem sampleItem({
  String id = 'sample-1',
  String title = 'Sample item',
  String summary = 'Summary',
  bool isEnabled = true,
}) {
  return SampleItem(
    id: id,
    title: title,
    summary: summary,
    isEnabled: isEnabled,
    updatedAt: DateTime.parse('2026-03-19T10:00:00.000Z'),
  );
}

Failure networkFailure([String message = 'Network failed']) =>
    Failure.network(message: message);

NetworkException networkException([String message = 'Network failed']) =>
    NetworkException(message);
