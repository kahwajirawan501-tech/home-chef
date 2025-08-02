import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Model/DepositReceiverModel.dart';
import 'package:home_chef/chef/profile/state.dart';
import '../../shared/network/local/cache_helper.dart';
import '../../shared/network/remote/dio_helper.dart';
import '../Model/CategoriesModel.dart';
import '../Model/ChefModel.dart';
import 'package:dio/dio.dart' as dio;
import '../Model/MealModel.dart';


class HomeChefProfileCubit extends Cubit<HomeChefProfileStates> {
  HomeChefProfileCubit() : super(HomeChefProfileInitialState());

  static HomeChefProfileCubit get(context) => BlocProvider.of(context);
  File? image;

  void updateImage(File file) {
    image = file;
    emit(HomeChefProfileImageUpdatedState(image!));
  }

  ChefModel? chefModel;

  Future<void> getProfileChefById({required String id}) async {
    print('🚀 [Cubit] بدأ تنفيذ getProfileChefById');
    print('📌 [Cubit] ID المرسل: $id');
    emit(HomeChefProfileLoadingState());

    try {
      final response = await DioHelper.getData(
        url: "user/$id",
        token: CacheHelper.getData(key: 'accessToken'),
      );

      if (response.statusCode == 200 && response.data != null) {
        print("📦 البيانات المستلمة: ${response.data}");

        chefModel = ChefModel.fromJson(response.data);

        print("✔️ تم تحميل ChefModel بنجاح:");
        print("  الاسم: ${chefModel?.fullName}");
        print("  الوصف: ${chefModel?.description}");
        print("  الصورة: ${chefModel?.profileImage}");

        await CacheHelper.saveData(key: "id", value: chefModel!.id);

        emit(HomeChefProfileSuccessState(response.statusCode));
      } else {
        print("⚠️ لم يتم تحميل البيانات بنجاح، Status: ${response.statusCode}");
        emit(HomeChefProfileErrorState(response.statusCode ?? -1));
      }
    } on dio.DioError catch (error) {
      int statusCode = error.response?.statusCode ?? -1;
      print('❌ خطأ من السيرفر. Status: $statusCode');
      print('📩 التفاصيل: ${error.response?.data}');
      emit(HomeChefProfileErrorState(statusCode));
    } catch (error) {
      print('🚨 خطأ غير متوقع: $error');
      emit(HomeChefProfileErrorState(-1));
    }
  }

  ///////////////////////////////////
  CategoryModel? categoryModel;
  List<CategoryModel> categories = [];

  Future<void> getCategoriesByChef(String chefId) async {
    try {
      emit(HomeChefProfileCategoryLoadingState());
      final response = await DioHelper.getData(
        url: 'categories/chef/$chefId',
        token: CacheHelper.getData(key: 'accessToken'),
      );
      categories = (response.data as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();

      emit(HomeChefProfileCategorySuccessState(response.statusCode));
    } catch (error) {
      emit(HomeChefProfileCategoryErrorState(-1));
      print('Error fetching categories: $error');
    }
  }

/////////////////////////////////////////////////////
  MealModel? mealModel;
  List<MealModel> meals = [];

  Future<void> getMealsByCategory(String categoryId) async {
    try {
      emit(HomeChefProfileMealLoadingState());
      final response = await DioHelper.getData(
        // url: 'categories/68236b7e051113d354d8ac35/meals',
        url: 'categories/$categoryId/meals',
        token: CacheHelper.getData(key: 'accessToken'),
      );
      meals = (response.data as List)
          .map((e) => MealModel.fromJson(e))
          .toList();

      emit(HomeChefProfileMealSuccessState(response.statusCode));
    } catch (error) {
      emit(HomeChefProfileMealErrorState(-1));
      print('Error fetching categories: $error');
    }
  }

///////////////////////////////////////////
  void updateChefProfile({
    required String fullName,
    required String bio,
    required String phoneNumber,
    required String addressId,
     List<String>? categories,
     List<DepositReceiver>? depositReceivers,
     int? depositThreshold,
     bool? available,
    File? image,
    required List<Map<String, Object>> addresses,

  }) async {
    emit(HomeChefEditProfileLoadingState());

    try {
      final token = CacheHelper.getData(key: 'accessToken');
      if (token == null) {
        emit(HomeChefEditProfileErrorState('Token not found'));
        return;
      }

      // تحضير قائمة المستقبلين
      final receiversJson = depositReceivers!.map((e) => e.toJson()).toList();

      final Map<String, dynamic> dataMap = {
        "fullName": fullName,
        "description": bio,
        "phoneNumber": phoneNumber,
        "addressId": addressId,
        "categories": categories,
        "depositReceivers": receiversJson,
        "depositThreshold": depositThreshold,
        "available": available,
      };

      if (image != null) {
        dataMap["profileImage"] = await dio.MultipartFile.fromFile(
          image.path,
          filename: image.path.split('/').last,
        );
      }

      final formData = dio.FormData.fromMap(dataMap);

      final response = await DioHelper.putDataWithFormData(
        url: 'user/chef',
        data: formData,
        token: token,
      );

      final userId = CacheHelper.getData(key: 'id');
      if (userId != null) {
        await getProfileChefById(id: userId);
      }

      emit(HomeChefEditProfileSuccessState(response.statusCode));
    } catch (e) {
      emit(HomeChefEditProfileErrorState(e.toString()));
    }
  }




}