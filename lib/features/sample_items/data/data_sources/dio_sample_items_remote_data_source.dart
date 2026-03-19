import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../models/sample_item_dto.dart';
import 'sample_items_remote_data_source.dart';

class DioSampleItemsRemoteDataSource implements SampleItemsRemoteDataSource {
  const DioSampleItemsRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<SampleItemDto>> fetchItems({CancelToken? cancelToken}) async {
    final response = await _apiClient.getList(
      '/sample-items',
      cancelToken: cancelToken,
    );

    final data = response.data ?? const <dynamic>[];
    return data
        .map((item) => SampleItemDto.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
  }
}
