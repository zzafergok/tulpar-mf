import 'dart:convert';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/storage/app_preferences.dart';
import '../models/sample_item_dto.dart';
import 'sample_items_local_data_source.dart';

class SharedPrefsSampleItemsLocalDataSource
    implements SampleItemsLocalDataSource {
  SharedPrefsSampleItemsLocalDataSource(this._preferences);

  static const _cacheKey = 'sample_items.cache';

  final AppPreferences _preferences;

  @override
  Future<List<SampleItemDto>> readItems() async {
    final rawValue = _preferences.getString(_cacheKey);
    if (rawValue == null || rawValue.isEmpty) {
      return const <SampleItemDto>[];
    }

    try {
      final decoded = jsonDecode(rawValue) as List<dynamic>;
      return decoded
          .map((item) => SampleItemDto.fromJson(item as Map<String, dynamic>))
          .toList(growable: false);
    } catch (_) {
      throw const CacheException('Failed to decode cached sample items.');
    }
  }

  @override
  Future<void> writeItems(List<SampleItemDto> items) async {
    final encoded = jsonEncode(
      items.map((item) => item.toJson()).toList(growable: false),
    );
    await _preferences.setString(_cacheKey, encoded);
  }
}
