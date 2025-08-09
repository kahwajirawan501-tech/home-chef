
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Login/cubit_login/states.dart' show ChangePassWordRepVisibilityState, ChangePassWordVisibilityState, LoginErrorState, LoginInitialStateStates, LoginLoadingState, LoginStates, LoginSuccessState;
import 'package:home_chef/chef/Model/ChefModel.dart';
import 'package:home_chef/chef/Model/LoginModel.dart' show ChefLoginModel;

import '../../../shared/network/remote/dio_helper.dart';

class LoginChefCubit extends Cubit<LoginStates> {
  LoginChefCubit() : super(LoginInitialStateStates());

  static LoginChefCubit get(context) => BlocProvider.of(context);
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
  //////////////////
  ChefLoginModel? chefLoginModel;
  void userLogin({
    required String email,
    required String password,
  }) async {
    emit(LoginLoadingState());

    try {
      final response = await DioHelper.postData(
        url: 'auth/signin',
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 201) {
        chefLoginModel = ChefLoginModel.fromJson(response.data);
        emit(LoginSuccessState(chefLoginModel!, response.statusCode!));
      } else {
        emit(LoginErrorState('Error: status code ${response.statusCode}'));
      }
    } catch (error) {
      print('Login Error: $error');
      emit(LoginErrorState(error.toString()));
    }
  }

}