import 'package:dio/dio.dart';

import '../models/sample_item_dto.dart';

abstract interface class SampleItemsRemoteDataSource {
  Future<List<SampleItemDto>> fetchItems({CancelToken? cancelToken});
}
