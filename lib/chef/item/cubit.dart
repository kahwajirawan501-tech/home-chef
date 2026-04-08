import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';

import 'package:home_chef/chef/Model/CategoriesModel.dart';
import 'package:home_chef/chef/item/state.dart';

import '../../shared/network/local/cache_helper.dart';
import '../../shared/network/remote/dio_helper.dart';

class HomeChefAddItemCubit extends Cubit<HomeChefAddItemStates> {
  HomeChefAddItemCubit() : super(HomeChefAddItemInitialState());

  static HomeChefAddItemCubit get(context) => BlocProvider.of(context);
  List<File?> images = List.generate(5, (_) => null);

  void updateImage(int index, File file) {
    images[index] = file;
    emit(
      HomeChefAddItemImagesUpdatedState(List.from(images)),
    );
  }
  bool isCheckedPickUp = false;

  void toggleCheckboxPickUp(bool value) {
    isCheckedPickUp = value;
    emit(HomeChefAddItemCheckboxPickUpChangedState(value));
  }

  bool isCheckedDelivery = false;

  void toggleCheckboxDelivery(bool value) {
    isCheckedDelivery = value;
    emit(HomeChefAddItemCheckboxDeliveryChangedState(value));
  }

  //   خيار البيع المباشر
  bool isDirectSale = false;

  void toggleDirectSale(bool value) {
    isDirectSale = value;
    emit(HomeChefAddItemDirectSaleChangedState(value));
  }
  void addMealToCategory({
    required String categoryId,
   // required String chefId,
    required String name,
    required int price,
    required String ingredients,
    required String details,
    required bool pickUp,
    required bool delivery,
    required bool direct,
    required bool notdirect,
    required List<String> photoPaths,

  }) async {
    emit(HomeChefAddItemLoadingState());

    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final chefId = CacheHelper.getData(key: 'chefId');

      final data = {
        "categoryId": categoryId,
        "chefId": chefId,
        "name": name,
        "photos": photoPaths,
        "price": price,
        "pickUp": pickUp,
        "delivery": delivery,
        "direct": direct,
        "notdirect": notdirect,
        "ingredients": ingredients,
        "details": details,
      };

      final response = await DioHelper.postData(
        url: 'categories/$categoryId/meals',
        data: data,
        token: token,
      );

      print("Meal Added: ${response.data}");

      emit(HomeChefAddItemSuccessState(response.data));
    } catch (error) {
      print("Error adding meal: $error");
      emit(HomeChefAddItemErrorState(error.toString()));
    }
  }
/////////////////////////////////////////////////////////////////////////////////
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
  ///////////////////////////////////////////////////////////////
  Future<List<String>> uploadImages(List<File> files) async {
    try {
      final token = CacheHelper.getData(key: 'accessToken');

      FormData formData = FormData();

      for (File file in files) {
        formData.files.addAll([
          MapEntry(
            "files",
            await MultipartFile.fromFile(
              file.path,
              filename: file.path.split('/').last,
            ),
          ),
        ]);
      }

      final response = await DioHelper.postData(
        url: "upload/meals",
        data: formData,
        token: token,
      );

      print("✅ Upload response: ${response.data}");

      // ✅ عدّل هنا لاستخراج المسارات الصحيحة من الـ List
      if (response.data is List) {
        return List<String>.from(response.data.map((item) => item['path']));
      }

      return [];
    } catch (e) {
      print("❌ Error uploading images: $e");
      return [];
    }
  }
  //////////////////////////////////////////////////
  void resetForm() {
    // صفّر الصور لـ 5 خانات فاضية
    images = List<File?>.filled(5, null, growable: false);

    // صفّر السويتشات/الشيكبوكسات
    isCheckedPickUp = false;
    isCheckedDelivery = false;
    isDirectSale = false;

    // بلّغ الواجهة إنو تم reset
    emit(HomeChefAddItemResetState(
      images: List<File?>.from(images),
      isCheckedPickUp: isCheckedPickUp,
      isCheckedDelivery: isCheckedDelivery,
      isDirectSale: isDirectSale,
    ));
  }


}
