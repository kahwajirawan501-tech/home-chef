import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/signin_login/cubit_signin/states.dart';

class SignInCubit extends Cubit<SignINStates> {
  SignInCubit() : super(SignINInitialStateStates());

  static SignInCubit get(context) => BlocProvider.of(context);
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

  Future<void> postSinIn({
    required String fullName,
    required String email,
    required String password,


  }) async {
    emit(SignINLoadingState());
    print("SignINLoadingState");

    await  DioHelper.postData(
        url: '/auth/signup',
        data:{
          "fullName":fullName,
          "email" :email,
          "password" : password
        }

    ).then((value) {
      print("data SinIn");
      print(value.data);

      print("SignINSuccessState");
      emit(SignINSuccessState(value.statusCode));
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("SignINErrorState");
      print(statusCode);
      emit(SignINErrorState(error,statusCode));
    });
  }


  Future<void> postSinInConformation({
    required String email,
    required String code,


  }) async {
    emit(SignINConformationLoadingState());
    print("SignINConformationLoadingState");

    await  DioHelper.postData(
        url: '/auth/signup_confiramtion',
        data:{
          "email" :email,
          "password" : code
        }

    ).then((value) {
      print("data SinIn");
      print(value.data);

      print("SignINConformationSuccessState");
      emit(SignINConformationSuccessState(value.data["accessToken"],value.data["refreshToken"],value.statusCode));
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("SignINConformationErrorState");
      emit(SignINConformationErrorState(error,statusCode));
    });
  }
}