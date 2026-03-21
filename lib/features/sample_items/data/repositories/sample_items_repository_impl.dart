import 'package:dio/dio.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/result/result.dart';
import '../../../../core/storage/app_preferences.dart';
import '../../domain/entities/sample_item.dart';
import '../../domain/repositories/sample_items_repository.dart';
import '../data_sources/sample_items_local_data_source.dart';
import '../data_sources/sample_items_remote_data_source.dart';
import '../mappers/sample_item_mapper.dart';

const _sampleItemsCacheTimestampKey = 'sample_items.cache.timestamp';

class SampleItemsRepositoryImpl implements SampleItemsRepository {
  const SampleItemsRepositoryImpl({
    required SampleItemsRemoteDataSource remoteDataSource,
    required SampleItemsLocalDataSource localDataSource,
    required AppPreferences preferences,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource,
       _preferences = preferences;

  static const Duration _cacheTimeToLive = Duration(hours: 24);

  final SampleItemsRemoteDataSource _remoteDataSource;
  final SampleItemsLocalDataSource _localDataSource;
  final AppPreferences _preferences;

  @override
  Future<Result<List<SampleItem>>> getItems({
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    try {
      if (!forceRefresh) {
        final cachedItems = await _localDataSource.readItems();
        if (cachedItems.isNotEmpty && _hasFreshCache()) {
          return Result.success(
            cachedItems.map((item) => item.toEntity()).toList(growable: false),
          );
        }
      }

      final remoteItems = await _remoteDataSource.fetchItems(
        cancelToken: cancelToken,
      );
      await _localDataSource.writeItems(remoteItems);
      await _preferences.setString(
        _sampleItemsCacheTimestampKey,
        DateTime.now().toUtc().toIso8601String(),
      );

      return Result.success(
        remoteItems.map((item) => item.toEntity()).toList(growable: false),
      );
    } catch (error) {
      return Result.failure(mapErrorToFailure(error));
    }
  }

  bool _hasFreshCache() {
    final cachedAtRaw = _preferences.getString(_sampleItemsCacheTimestampKey);
    if (cachedAtRaw == null || cachedAtRaw.isEmpty) {
      return false;
    }

    final cachedAt = DateTime.tryParse(cachedAtRaw);
    if (cachedAt == null) {
      return false;
    }

    return DateTime.now().toUtc().difference(cachedAt.toUtc()) <=
        _cacheTimeToLive;
  }
}
