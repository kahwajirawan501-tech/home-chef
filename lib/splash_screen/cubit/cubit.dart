import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/categoriesModel.dart';
import 'package:home_chef/Model/chefModel.dart';
import 'package:home_chef/Model/chef_by_categories_Model.dart' show ChefByCategoriesModel;
import 'package:home_chef/Model/deliveryModel.dart';
import 'package:home_chef/Model/user_Model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/signin_login/cubit_chef/states.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';
import 'package:home_chef/splash_screen/cubit/states.dart';
import 'package:home_chef/splash_screen/splashScreen.dart';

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
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("GetCategoriesErrorState");
      print(error.toString());
      emit(GetCategoriesErrorState(message));
    });
  }

  // for get user information by id
  ChefModel? chefModel;
  UserModel? userModel;
  DeliveryModel? deliveryModel;
  Future<void> getInformationUserById({required String idChef,required String role}) async {
    emit(UserInformationByIdLoadingState());
    print("UserInformationByIdLoadingState");

    await  DioHelper.getData(
      url: '/user/$idChef',
    ).then((value) {

      print(value.data);
      if (role == "chef") {
        chefModel = ChefModel.fromJson(value.data);
        CacheHelper.saveData(key: "fullName", value: chefModel!.fullName);
        imageProfile = chefModel!.profileImage ?? '';
        phoneNumberUser = chefModel!.phoneNumber ?? '';
        bioUser = chefModel!.description ?? '';
        chefId=chefModel!.sId;
      //  depositThreshold=chefModel!.depositThreshold?? 0;
      } else if (role == "user") {
        userModel = UserModel.fromJson(value.data);
        CacheHelper.saveData(key: "fullName", value: userModel!.fullName); // ✅ صحح هنا
        imageProfile = userModel!.profileImage ?? '';
        phoneNumberUser = userModel!.phoneNumber ?? '';
        bioUser = userModel!.description ?? '';
      } else if (role == "delivery") {
        deliveryModel = DeliveryModel.fromJson(value.data);
        CacheHelper.saveData(key: "fullName", value: deliveryModel!.fullName); // ✅ صحح هنا
        imageProfile = deliveryModel!.profileImage ?? '';
        phoneNumberUser = deliveryModel!.phoneNumber ?? '';
      }


      print("UserInformationByIdSuccessState");
      emit(UserInformationByIdSuccessState());
    }).catchError((error) {
      print(error.toString());
      print("PostFileErrorStateStates");

      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      emit(UserInformationByIdErrorState(message));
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
      print(error.toString());
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("GetChefByCategoriesErrorState");
      emit(GetChefByCategoriesErrorState(message));
    });
  }
  void logOut(BuildContext context) async {
    emit(LogoutLoadingState());

    try {
      // مسح بيانات الكاش
      await CacheHelper.removeData(key: 'accessToken');
      await CacheHelper.removeData(key: 'refreshToken');
      await CacheHelper.removeData(key: 'id');
      await CacheHelper.removeData(key: 'role');
      await CacheHelper.removeData(key: 'email');
      await CacheHelper.removeData(key: 'fullName');

      // إعادة تعيين المتغيرات المحلية
      bioUser = "";
      phoneNumberUser = "";
      imageProfile = null;

      accessToken = "";
      refreshToken = "";
      chefId = "";

      // التنقل لصفحة SplashScreen بعد المسح
      navigateAndFinish(widget: SplashScreen(), context: context);

      emit(LogoutSucssessfullStateStates());
    } catch (error) {
      print("Logout Error: $error");
      emit(LogoutErrorStateStates());
    }
  }

}