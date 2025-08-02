import 'package:home_chef/Model/sign_in_Model.dart';

abstract class SignINStates{}
class SignINInitialStateStates extends SignINStates {}

class SignINLoadingState extends SignINStates {}
class SignINSuccessState extends SignINStates {

  final int value;
  SignINSuccessState({required this.value});
}
class SignINErrorState extends SignINStates {
 String messge;
  SignINErrorState(this.messge);
}

class SignINIsPasswordStateStates extends SignINStates {
  bool isPassword = true;

  SignINIsPasswordStateStates(this.isPassword);
}
class ChangePassWordVisibilityState extends SignINStates{}
class ChangePassWordRepVisibilityState extends SignINStates{}


class SignINConformationLoadingState extends SignINStates {}
class SignINConformationSuccessState extends SignINStates {
final SignInModel signInModel;
final int value;

  SignINConformationSuccessState(this.signInModel, this.value  );
}
class SignINConformationErrorState extends SignINStates {
  String message;
  SignINConformationErrorState(this.message);
}
