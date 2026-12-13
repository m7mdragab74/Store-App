import 'package:store_app/model/usermodel.dart';
import 'package:store_app/services/Endpoints.dart';
import 'package:store_app/services/dio_service.dart';

class Userservice {
  static final DioService _dioService = DioService();
  static Future<List<Usermodel>> getusers() async {
    final response = await _dioService.getData(endpoint: Endpoints.users);
    final users = (response.data as List)
        .map((user) => Usermodel.fromjson(user))
        .toList();
    return users;
  }

  static Future<Usermodel?> checkemailandpass(
      String username, String password) async {
    List<Usermodel> users = await getusers();
    for (var user in users) {
      if (user.username == username && user.password == password) {
        return user;
      }
    }
    return null;
  }

  static Future<void> Signup(Map<String, dynamic> user) async {
    try {
      final response = await _dioService.postData(
        endpoint: Endpoints.users,
        data: user,
      );
      if (response.statusCode == 200) {
        print('User signed up successfully');
      } else {
        print("Failed to sign up");
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
