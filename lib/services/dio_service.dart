import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:store_app/services/Endpoints.dart';

class DioService {
  late Dio _dio;
  DioService() {
    BaseOptions baseOptions = BaseOptions(
      baseUrl: Endpoints.baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 90),
      receiveTimeout: const Duration(seconds: 90),
    );
    _dio = Dio(baseOptions);
    _dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true));
  }

  Future<Response> getData(
      {Map<String, dynamic>? query, required String endpoint}) async {
    return await _dio.get(endpoint, queryParameters: query);
  }

  Future<Response> postData(
      {Map<String, dynamic>? query,
      required Map<String, dynamic> data,
      required String endpoint}) async {
    return await _dio.post(endpoint, queryParameters: query, data: data);
  }
}
