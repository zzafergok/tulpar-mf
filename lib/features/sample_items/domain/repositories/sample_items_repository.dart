import 'package:dio/dio.dart';

import '../../../../core/result/result.dart';
import '../entities/sample_item.dart';

abstract interface class SampleItemsRepository {
  Future<Result<List<SampleItem>>> getItems({
    bool forceRefresh = false,
    CancelToken? cancelToken,
  });
}
