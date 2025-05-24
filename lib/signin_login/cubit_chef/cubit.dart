import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/signin_login/cubit_chef/states.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';

class ChefCubit extends Cubit<ChefSubmitStates> {
  ChefCubit() : super(ChefSubmitInitialStateStates());

  static ChefCubit get(context) => BlocProvider.of(context);
  IconData suffix = Icons.visibility_off_outlined;
  bool isPasswordShown = true;


  List<String> selectedItems = [];
  void toggleSelection(String item) {

      if (selectedItems.contains(item)) {
        selectedItems.remove(item);
      } else {
        selectedItems.add(item);
      }

  }
  bool isSelected(String label){
    return selectedItems.contains(label);
  }
 //for upload cv file
  Future<void> postFile(File selectedFile ) async {
    emit(ChefSubmitPDFLoadingState());
    print("ChefSubmitPDFLoadingState");

    FormData formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        selectedFile.path,
        filename: selectedFile.path.split('/').last, // هذا جيد هنا
      ),
    });

    await  DioHelper.postDataWithFormData(
      url: '/upload/cv',
      data: formData,
    ).then((value) {
      print(value.data);

      print("ChefSubmitPDFSuccessState");
      emit(ChefSubmitPDFSuccessState());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("ChefSubmitPDFErrorState");
      emit(ChefSubmitPDFErrorState(error));
    });
  }

 // for post chef submit
  Future<void> postSubmitChef({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String address,
    required String gender,
    required String experience,
    required List<String>categories,
    final String ?cv

  }) async {
    emit(ChefSubmitLoadingState());
    print("ChefSubmitLoadingState");

    await  DioHelper.postData(
      url: '/chef/submit-app',
      data:{
        "fullName":fullName,
        "email" :email,
        "phoneNumber" : phoneNumber,
        "address" :address,
        "gender" : gender,
        "experience" : experience,
        "categories" : categories,
         "cv" : cv

      }

    ).then((value) {
      print(value.data);

      print("ChefSubmitSuccessState");
      emit(ChefSubmitSuccessState());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("ChefSubmitErrorState");
      emit(ChefSubmitErrorState(error));
    });
  }

}