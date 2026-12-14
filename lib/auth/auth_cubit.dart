import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_app/auth/auth_state.dart';
import 'package:store_app/auth/login_model.dart';
import 'package:store_app/auth/login_repo.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginRepo _loginRepo;
  AuthCubit(this._loginRepo) : super(AuthInitial());
  Future<void> login(LoginModel loginModel) async {
    emit(AuthLoading());
    try {
      log("5");
      final token = await _loginRepo.login(loginModel);
      log("6");
      emit(AuthLoaded(token));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
