


import '../../Model/LoginModel.dart';

abstract class LoginStates {}

class LoginInitialStateStates extends LoginStates {}
class LoginLoadingState extends LoginStates {}
class LoginSuccessState extends LoginStates {

  final ChefLoginModel chefLoginModel;
  final int statusCode;  // هنا تضيف كود الحالة

  LoginSuccessState(this.chefLoginModel, this.statusCode);
  }


class LoginErrorState extends LoginStates {
  var error;

  LoginErrorState(this.error);
}

class LoginIsPasswordStateStates extends LoginStates {
  bool isPassword = true;

  LoginIsPasswordStateStates(this.isPassword);
}

class ChangePassWordVisibilityState extends LoginStates{}
class ChangePassWordRepVisibilityState extends LoginStates{}