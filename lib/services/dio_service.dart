import 'package:dio/dio.dart';
import 'package:store_app/services/Endpoints.dart';

class DioService {
  late Dio _dio;
  DioService() {
    BaseOptions baseOptions = BaseOptions(
        baseUrl: Endpoints.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {"Accept": "application/json"});
    _dio = Dio(baseOptions);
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
