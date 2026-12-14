import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:store_app/auth/login_model.dart';
import 'package:store_app/services/dio_service.dart';
import 'package:store_app/services/endpoints.dart';

class LoginRepo {
  final DioService _dioService = DioService();
  Future<String> login(LoginModel loginModel) async {
    try {
      log("1");
      final response = await _dioService.postData(
          data: loginModel.toJson(), endpoint: Endpoints.login);
      log("2");
      if (response.statusCode == 200) {
        return response.data["token"];
      }
      log("3");
      return 'Login failed with status code ${response.statusCode}';
    } on DioException catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
