import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/sign_in_Model.dart';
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
    // String? token = await FirebaseMessaging.instance.getToken();
    // print("📱 FCM Token: $token");
    await  DioHelper.postData(
        url: '/auth/signup',
        data:{
          "fullName":fullName,
          "email" :email,
          "password" : password,
        }

    ).then((value) {
      print("data SinIn");
      print(value.data);

      print("SignINSuccessState");
      emit(SignINSuccessState(value: value.statusCode!));
    }).catchError((error) {
      print("SignINErrorState");
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }         emit(SignINErrorState(message));
    });
  }

  late SignInModel signInModel;
  Future<void> postSinInConformation({
    required String email,
    required String code,


  }) async {
    emit(SignINConformationLoadingState());
    print("SignINConformationLoadingState");
    String? token = await FirebaseMessaging.instance.getToken();
    print("📱 FCM Token: $token");
    await  DioHelper.postData(
        url: '/auth/signup_confiramtion',
        data:{
          "email" :email,
          "code" : code,
          'fcmToken':token        }

    ).then((value) {
      print("data SinIn");
      print(value.data);
      signInModel = SignInModel.fromJson(value.data);
      print("SignINConformationSuccessState");
      emit(SignINConformationSuccessState(signInModel,value.statusCode!));
    }).catchError((error) {
      String message = 'Unexpected error occurred';
     print(error.toString());
      // if (error.response != null && error.response?.data != null) {
      //   message = error.response?.data['message'] ?? message;
      // }         print("SignINConformationErrorState");
      emit(SignINConformationErrorState(message));
    });
  }
}