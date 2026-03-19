import 'package:dio/dio.dart';

import '../../../../core/errors/failure_mapper.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/sample_item.dart';
import '../../domain/repositories/sample_items_repository.dart';
import '../data_sources/sample_items_local_data_source.dart';
import '../data_sources/sample_items_remote_data_source.dart';
import '../mappers/sample_item_mapper.dart';

class SampleItemsRepositoryImpl implements SampleItemsRepository {
  const SampleItemsRepositoryImpl({
    required SampleItemsRemoteDataSource remoteDataSource,
    required SampleItemsLocalDataSource localDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _localDataSource = localDataSource;

  final SampleItemsRemoteDataSource _remoteDataSource;
  final SampleItemsLocalDataSource _localDataSource;

  @override
  Future<Result<List<SampleItem>>> getItems({
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    try {
      if (!forceRefresh) {
        final cachedItems = await _localDataSource.readItems();
        if (cachedItems.isNotEmpty) {
          return Result.success(
            cachedItems.map((item) => item.toEntity()).toList(growable: false),
          );
        }
      }

      final remoteItems = await _remoteDataSource.fetchItems(
        cancelToken: cancelToken,
      );
      await _localDataSource.writeItems(remoteItems);

      return Result.success(
        remoteItems.map((item) => item.toEntity()).toList(growable: false),
      );
    } catch (error) {
      return Result.failure(mapErrorToFailure(error));
    }
  }
}
