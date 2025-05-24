import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/categoriesModel.dart';
import 'package:home_chef/Model/chef_by_categories_Model.dart' show ChefByCategoriesModel;
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/signin_login/cubit_chef/states.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';
import 'package:home_chef/splash_screen/cubit/states.dart';

class SplashCubit extends Cubit<SplashStates> {
  SplashCubit() : super(SplashInitialStateStates());

  static SplashCubit get(context) => BlocProvider.of(context);

  Future<void> updateFcmToken(String fcmToken) async {
    emit(NotificationSplashLoading());

    try {
      final response = await DioHelper.postData(
        url: 'users/update-fcm-token',
        data: {'fcmToken': fcmToken},
        // token: ... أضف توكن المستخدم هنا إذا متوفر
      );

      if (response.statusCode == 200) {
        print('FCM token updated successfully');
        emit(NotificationSplashSuccess());
      } else {
        print('Failed to update FCM token');
        emit(NotificationSplashFailure('Failed to update FCM token'));
      }
    } catch (e) {
      print('Error updating FCM token: $e');
      emit(NotificationSplashFailure(e.toString()));
    }
  }


  List<Categories> categoriesList = [];
  void getCategories(){
    emit(GetCategoriesLoadingState());
    print("GetCategoriesLoadingState");
    DioHelper.getData(
        url:'categories',
    ).then((value)
    {
      print("Categories data splash");
      print(value.data);

      categoriesList = List<Categories>.from(
        value.data.map((item) => Categories.fromJson(item)),
      );

     emit(GetCategoriesSuccessState());
     print("GetCategoriesSuccessState");
    }
    ).catchError((error){
      // int statusCode = error.response?.statusCode ?? -1;
      print("GetCategoriesErrorState");
      print(error.toString());
      emit(GetCategoriesErrorState(error));
    });
  }

  // for get user information by id

  Future<void> getInformationUserById({required String idChef}) async {
    emit(UserInformationByIdLoadingState());
    print("UserInformationByIdLoadingState");

    await  DioHelper.getData(
      url: '/user/{$idChef}',
    ).then((value) {
      print(value.data);
      print("UserInformationByIdSuccessState");
      emit(UserInformationByIdSuccessState());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("UserInformationByIdErrorState");
      emit(UserInformationByIdErrorState(error));
    });
  }


  List<ChefByCategoriesModel> chefByCategories = [];
  // for get chefs by categories
  Future<void> getChefsByCategories({required String idCategories}) async {
    emit(GetChefByCategoriesLoadingState());
    print("GetChefByCategoriesLoadingState");
    await  DioHelper.getData(
      url: '/categories/$idCategories/chefs',

    ).then((value) {

      chefByCategories = List<ChefByCategoriesModel>.from(
        value.data.map((item) => ChefByCategoriesModel.fromJson(item)),
      );

      print("GetChefByCategoriesSuccessState");
      emit(GetChefByCategoriesSuccessState());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print(statusCode);
      print("GetChefByCategoriesErrorState");
      emit(GetChefByCategoriesErrorState(error));
    });
  }

}