import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/drawer/setting/cubit/states.dart';



class SettingCubit extends Cubit<SettingStates> {
  SettingCubit() : super(SettingStatesInitialStateStates());

  static SettingCubit get(context) => BlocProvider.of(context);

  IconData oldSuffix=Icons.visibility_outlined;
  bool isOldPasswordShown=true;
  void changeOldPasswordVisibility(){
    isOldPasswordShown=!isOldPasswordShown;
    oldSuffix=isOldPasswordShown?Icons.visibility_outlined:Icons.visibility_off_outlined;
    emit(ChangeOldPassWordVisibilityState ());
  }

  IconData newSuffix=Icons.visibility_outlined;
  bool isNewPasswordShown=true;
  void changeNewPasswordVisibility(){
    isNewPasswordShown=!isNewPasswordShown;
    newSuffix=isNewPasswordShown?Icons.visibility_outlined:Icons.visibility_off_outlined;
    emit(ChangeNewPassWordVisibilityState ());
  }

  IconData configSuffix=Icons.visibility_outlined;
  bool isConfigPasswordShown=true;
  void changeConfigPasswordVisibility(){
    isConfigPasswordShown=!isConfigPasswordShown;
    configSuffix=isConfigPasswordShown?Icons.visibility_outlined:Icons.visibility_off_outlined;
    emit(ChangeConfigPassWordVisibilityState ());
  }

  void changePassword(String email,String oldPassword, String newPassword ){
    emit(ChangeLoadPassWord());
    print("ChangeLoadPassWord");

    DioHelper.postData(
        url:'/auth/change-password',
        token:CacheHelper.getData(key: "accessToken"),

        data: {
          "email": email,
          "oldPassword": oldPassword,
          "newPassword": newPassword
        }).then((value)
    {
      print("ChangeSucsessfulPassWord");
      emit(ChangeSucsessfulPassWord());

    }

    ).catchError((error){
      int statusCode = error.response?.statusCode ?? -1;
      print(error.toString());
      print("ChangeErrorPassWord");
      emit(ChangeErrorPassWord());
    });
  }

}