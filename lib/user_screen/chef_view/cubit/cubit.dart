import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/meals_by_categories_Model.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/chef_view/cubit/states.dart';

class ChefViewCubit extends Cubit<ChefViewStates> {
  ChefViewCubit() : super(ChefViewInitialStateStates());

  static ChefViewCubit get(context) => BlocProvider.of(context);

 // for get mealInformation by idMeal

  Future<void> getMealsInformationById({required String idMeal}) async {
    emit(GetMealInformationByIdLoadingState());
    print("GetMealInformationByIdLoadingState");

    await  DioHelper.getData(
      url: '/meals/$idMeal',
    ).then((value) {
      print(value.data);
      mealsByCategoriesChef = List<MealsByCategoriesModel>.from(
        value.data.map((item) => MealsByCategoriesModel.fromJson(item)),
      );
      print("GetMealInformationByIdSuccessState");
      emit(GetMealInformationByIdSuccessState());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("GetMealInformationByIdErrorState");
      emit(GetMealInformationByIdErrorState(message));
    });
  }


// for get meals by idCategories
  List<MealsByCategoriesModel>mealsByCategoriesChef=[];
Future<void> getMealsByCategoriesById({required String idCategories ,required String idChef}) async {
  emit(GetMealsByCategoriesLoadingState());
  print("GetMealsByCategoriesLoadingState");

  await  DioHelper.getData(
    url: '/meals/by-category?categoryId=${idCategories}&chefId=${idChef}',
  ).then((value) {
    print(value.data);
    mealsByCategoriesChef = List<MealsByCategoriesModel>.from(
      value.data.map((item) => MealsByCategoriesModel.fromJson(item)),
    );
    print("GetMealsByCategoriesSuccessState");
    emit(GetMealsByCategoriesSuccessState());
  }).catchError((error) {
    String message = 'Unexpected error occurred';

    if (error is DioError) {
      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
    } else {
      print('Non-Dio error: $error');
    }

    print("GetMealsByCategoriesErrorState");
    emit(GetMealsByCategoriesErrorState(message));
  }
  );
}}
