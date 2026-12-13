sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthLoaded extends AuthState {
  final String token;
  AuthLoaded(this.token);
}

class AuthError extends AuthState {
  final String errorMessage;
  AuthError(this.errorMessage);
}
