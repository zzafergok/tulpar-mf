import 'package:dio/dio.dart';

import '../../../../core/result/result.dart';
import '../entities/sample_item.dart';
import '../repositories/sample_items_repository.dart';

class RefreshSampleItemsUseCase {
  const RefreshSampleItemsUseCase(this._repository);

  final SampleItemsRepository _repository;

  Future<Result<List<SampleItem>>> call({CancelToken? cancelToken}) {
    return _repository.getItems(forceRefresh: true, cancelToken: cancelToken);
  }
}
