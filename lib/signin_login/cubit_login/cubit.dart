import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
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
      print("LoginErrorState");
      print(error.toString());
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }         emit(LoginErrorState(message));
    });
  }
  // late LoginModel loginModelGoogle;
  // Future<void> loginWithGoogle() async {
  //   final GoogleSignIn googleSignIn = GoogleSignIn(
  //     scopes: ['email'],
  //   );
  //
  //   await googleSignIn
  //       .signOut(); // تسجيل الخروج إذا كان هناك مستخدم مسجل مسبقًا
  //   final user = await googleSignIn.signIn();
  //   if (user != null) {
  //     final googleSignInAuthentication = await user.authentication;
  //     final String token = googleSignInAuthentication.accessToken!;
  //     final String email = user.email;
  //     String? tokenfcm = await FirebaseMessaging.instance.getToken();
  //     await DioHelper.postData(url: "auth/google-login", data: {
  //       'email': email,
  //       'token': token,
  //       'fcmToken':tokenfcm
  //     }).then((value) {
  //       print("send email succ");
  //       print(user.email);
  //       print(value.data);
  //       loginModelGoogle=LoginModel.fromJson(value.data);
  //       emit(LoginGoogleSkilledSuccessState(usert,value.statusCode));
  //     }).catchError((error) {
  //       int statusCode = error.response?.statusCode ?? -1;
  //
  //       emit(LoginGoogleSkilledErrorState(statusCode));
  //
  //       print(statusCode);
  //     });
  //   }
  // }

  Future<void> postForgotPassword({
    required String email,


  }) async {
    emit(ForgotPasswordLoadingState());
    print("ForgotPasswordLoadingState");

    await  DioHelper.postData(
        url: '/auth/forgot-password',
        token:CacheHelper.getData(key: "accessToken"), //CacheHelper.getData(key: "accessToken"),

        data:{
          "email" :email,

        }

    ).then((value) {
      print("data login");
      print(value.data);

      print("ForgotPasswordSuccessState");
      emit(ForgotPasswordSuccessState(value.statusCode));
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }         print("ForgotPasswordErrorState");
      emit(ForgotPasswordErrorState(message));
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
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }         print("ResetPasswordErrorState");
      emit(ResetPasswordErrorState(message));
    });
  }
}