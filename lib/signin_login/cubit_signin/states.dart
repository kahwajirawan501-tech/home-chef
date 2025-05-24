abstract class SignINStates{}
class SignINInitialStateStates extends SignINStates {}

class SignINLoadingState extends SignINStates {}
class SignINSuccessState extends SignINStates {

  var value;

  SignINSuccessState(this.value);
}
class SignINErrorState extends SignINStates {
  var error;
  int statusCode;
  SignINErrorState(this.error,this.statusCode);
}

class SignINIsPasswordStateStates extends SignINStates {
  bool isPassword = true;

  SignINIsPasswordStateStates(this.isPassword);
}
class ChangePassWordVisibilityState extends SignINStates{}
class ChangePassWordRepVisibilityState extends SignINStates{}


class SignINConformationLoadingState extends SignINStates {}
class SignINConformationSuccessState extends SignINStates {
  final String token;
  final String refreshToken;
  var value;

  SignINConformationSuccessState(this.token, this.refreshToken,this.value, );
}
class SignINConformationErrorState extends SignINStates {
  var error;
  int statusCode;
  SignINConformationErrorState(this.error,this.statusCode);
}
