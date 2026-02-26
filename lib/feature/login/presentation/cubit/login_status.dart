part of 'login_cubit.dart';

sealed class LoginStatus {}

class LoginInitial extends LoginStatus {}

class LoginLoading extends LoginStatus {}

class LoginSuccess extends LoginStatus {
  final LoginModel loginModel;
  LoginSuccess(this.loginModel);
}

class LoginFailure extends LoginStatus {
  final String errorMessage;

  LoginFailure(this.errorMessage);
}
