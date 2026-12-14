import 'package:material_ui/material_ui.dart';
import 'package:store_app/model/usermodel.dart';

class UserProvider with ChangeNotifier {
  String? username;
  Usermodel? userdata;
  void setUserData(Usermodel user) {
    userdata = user;
    notifyListeners();
  }
}
