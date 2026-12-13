import 'package:store_app/auth/login_model.dart';
import 'package:store_app/services/dio_service.dart';
import 'package:store_app/services/endpoints.dart';

class LoginRepo {
  final DioService _dioService = DioService();
  Future<String> login(LoginModel loginModel) async {
    try {
      final response = await _dioService.postData(
          data: loginModel.toJson(), endpoint: Endpoints.login);
      if (response.statusCode == 200) {
        return response.data["data"]["token"];
      }
      return 'Login failed with status code ${response.statusCode}';
    } catch (e) {
      return e.toString();
    }
  }
}
