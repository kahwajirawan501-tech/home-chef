import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/LoginModel.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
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
 late LoginModel loginModel;
  Future<void> postLogin({
    required String email,
    required String password,


  }) async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("📱 FCM Token: $token");
emit(LoginLoadingState());
    print("LoginLoadingState");

    await  DioHelper.postData(
        url: '/auth/signin',
        data:{
          "email" :email,
          "password" : password,
          'fcmToken':token
        }

    ).then((value) {
      print("data login");
      print(value.data);
      loginModel=LoginModel.fromJson(value.data);
      print("LoginSuccessState");
      emit(LoginSuccessState(
        loginModel: loginModel,
        value: value.statusCode!,
      ));
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("LoginErrorState");
      print(error.toString());
      emit(LoginErrorState(error,statusCode));
    });
  }


  Future<void> postForgotPassword({
    required String email,


  }) async {
    emit(ForgotPasswordLoadingState());
    print("ForgotPasswordLoadingState");

    await  DioHelper.postData(
        url: '/auth/forgot-password',
        token:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4MjFkZDY0ZjBkODNhZTlhZTY4ZWQzNSIsImZ1bGxOYW1lIjoicmF3YW4iLCJlbWFpbCI6ImthaHdhamlyYXdhbjUwMUBnbWFpbC5jb20iLCJyb2xlIjoiZ3Vlc3QiLCJpYXQiOjE3NDcxMjQyNDYsImV4cCI6MTc0NzIxMDY0Nn0.1dcWcAgWKMbfKTqM96Y2IrM1hu6Tj11ACW7BA628EuY", //CacheHelper.getData(key: "accessToken"),

        data:{
          "email" :email,

        }

    ).then((value) {
      print("data login");
      print(value.data);

      print("ForgotPasswordSuccessState");
      emit(ForgotPasswordSuccessState(value.statusCode));
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("ForgotPasswordErrorState");
      emit(ForgotPasswordErrorState(error,statusCode));
    });
  }



  Future<void> postResetPassword({
    required String email,
    required String token,
    required String newPassword


  }) async {
    emit(ResetPasswordLoadingState());
    print("ResetPasswordLoadingState");

    await  DioHelper.postData(
        url: '/auth/reset-password',
        data:{
          "email" :email,
          "token" : token,
          "newPassword" : newPassword
        }

    ).then((value) {
      print("data login");
      print(value.data);

      print("ResetPasswordSuccessState");
      emit(ResetPasswordSuccessState(value.statusCode));
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("ResetPasswordErrorState");
      emit(ResetPasswordErrorState(error,statusCode));
    });
  }
}