import 'package:dio/dio.dart';

import '../errors/app_exception.dart';
import 'dio_exception_mapper.dart';

class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  CancelToken newCancelToken() => CancelToken();

  Future<Response<List<dynamic>>> getList(
    String path, {
    CancelToken? cancelToken,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await _dio.get<List<dynamic>>(
        path,
        cancelToken: cancelToken,
        queryParameters: queryParameters,
      );
    } on DioException catch (error) {
      throw mapDioException(error);
    } on AppException {
      rethrow;
    } catch (error) {
      throw UnexpectedException(error.toString());
    }
  }
}
