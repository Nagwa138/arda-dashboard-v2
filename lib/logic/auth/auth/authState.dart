abstract class AuthState {}

class FirstState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthSuccessful extends AuthState {}

class AuthError extends AuthState {
  final String error;
  AuthError({required this.error});
}

class LoginLoading extends AuthState {

}

class LoginLoaded extends AuthState {

}

class PasswordVisibilityChanged extends AuthState {

}

class LoginError extends AuthState {
final String error;

LoginError(this.error,);
}

class ForgotPasswordLoading extends AuthState {

}

class ForgotPasswordSuccess extends AuthState {

}

class ForgotPasswordError extends AuthState {
final String error;

ForgotPasswordError(this.error,);
}


class VerifyCodeLoading extends AuthState {

}

class VerifyCodeSuccess extends AuthState {

}

class VerifyCodeError extends AuthState {
final String error;

VerifyCodeError(this.error,);
}



class ChangePasswordLoading extends AuthState {

}

class ChangePasswordSuccess extends AuthState {

}

class ChangePasswordError extends AuthState {
final String error;

ChangePasswordError(this.error,);
}


