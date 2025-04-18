import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialStateStates());

  static LoginCubit get(context) => BlocProvider.of(context);
  IconData suffix = Icons.visibility_off_outlined;
  bool isPasswordShown = true;


  void changePasswordVisibility() {
    isPasswordShown = !isPasswordShown;
    suffix = !isPasswordShown
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;
    emit(ChangePassWordVisibilityState());
  }
  IconData suffixRep = Icons.visibility_off_outlined;
  bool isPasswordShownRep = true;
  void changeRepPasswordVisibility() {
    isPasswordShownRep = !isPasswordShownRep;
    suffixRep = !isPasswordShownRep
        ? Icons.visibility_outlined
        : Icons.visibility_off_outlined;
    emit(ChangePassWordRepVisibilityState());
  }
}