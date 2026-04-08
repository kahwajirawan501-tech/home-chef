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
  String fileCv="";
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
      final responseData = value.data as Map<String, dynamic>;

      String originalName = responseData['originalname'];
      String filePath = responseData['path'];
      fileCv = filePath;
      print("ChefSubmitPDFSuccessState");
      emit(ChefSubmitPDFSuccessState());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("ChefSubmitPDFErrorState");
      emit(ChefSubmitPDFErrorState(message));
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
    required String age,
    required List<String>categories,

  }) async {
    emit(ChefSubmitLoadingState());
    print("ChefSubmitLoadingState");
    Map<String, dynamic> data = {};
    if (fullName.isNotEmpty) data['fullName'] = fullName;
    if (phoneNumber.isNotEmpty) data['phoneNumber'] = phoneNumber;
    if (email.isNotEmpty) data['email'] = email;
    if (address.isNotEmpty) data['address'] = address;

    if (gender.isNotEmpty) {
      // تحويل القيمة المدخلة إلى القيمة المتوقعة
      if (gender == 'أنثى') {
        data['gender'] = 'female';
      } else if (gender == 'ذكر') {
        data['gender'] = 'male';
      }
    }

    if (experience.isNotEmpty) data['experience'] = experience;
    if (categories.isNotEmpty) {
      data['categories'] = categories;  // تحويل القائمة إلى سلسلة نصية مفصولة بفواصل
    }
    data['age'] = int.parse(age);

    if (fileCv.isNotEmpty) data['cv'] = fileCv;
print(data);

    await  DioHelper.postData(
      url: '/chef/submit-app',
      data:data

    ).then((value) {
      print(value.data);

      print("ChefSubmitSuccessState");
      emit(ChefSubmitSuccessState());
    }).catchError((error) {
      String message = 'Unexpected error occurred';
      print(error.toString());

      // if (error.response != null && error.response?.data != null) {
      //   message = error.response?.data['message'] ?? message;
      // }      print("ChefSubmitErrorState");
      emit(ChefSubmitErrorState(message));
    });
  }

}