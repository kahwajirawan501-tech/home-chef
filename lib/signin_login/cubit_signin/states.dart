abstract class SignINStates{}
class SignINInitialStateStates extends SignINStates {}
class SignINLoadingState extends SignINStates {}
class SignINSuccessState extends SignINStates {

}
class SignINErrorState extends SignINStates {
  var error;

  SignINErrorState(this.error);
}

class SignINIsPasswordStateStates extends SignINStates {
  bool isPassword = true;

  SignINIsPasswordStateStates(this.isPassword);
}
class ChangePassWordVisibilityState extends SignINStates{}
class ChangePassWordRepVisibilityState extends SignINStates{}