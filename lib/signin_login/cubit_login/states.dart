abstract class LoginStates {}

class LoginInitialStateStates extends LoginStates {}

class LoginLoadingState extends LoginStates {}
class LoginSuccessState extends LoginStates {
  final String token;
  final String refreshToken;
  var value;
  LoginSuccessState(this.token, this.refreshToken,this.value);

}
class LoginErrorState extends LoginStates {
  var error;
  int statusCode;
  LoginErrorState(this.error,this.statusCode);
}

class LoginIsPasswordStateStates extends LoginStates {
  bool isPassword = true;

  LoginIsPasswordStateStates(this.isPassword);
}

class ChangePassWordVisibilityState extends LoginStates{}
class ChangePassWordRepVisibilityState extends LoginStates{}


class ForgotPasswordLoadingState extends LoginStates {}
class ForgotPasswordSuccessState extends LoginStates {

  var value;
  ForgotPasswordSuccessState(this.value);

}
class ForgotPasswordErrorState extends LoginStates {
  var error;
  int statusCode;
  ForgotPasswordErrorState(this.error,this.statusCode);
}

class ResetPasswordLoadingState extends LoginStates {}
class ResetPasswordSuccessState extends LoginStates {

  var value;
  ResetPasswordSuccessState(this.value);

}
class ResetPasswordErrorState extends LoginStates {
  var error;
  int statusCode;
  ResetPasswordErrorState(this.error,this.statusCode);
}