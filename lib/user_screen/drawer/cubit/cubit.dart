import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/addressModel.dart';
import 'package:home_chef/Model/chefModel.dart';
import 'package:home_chef/Model/deliveryModel.dart';
import 'package:home_chef/Model/notificationModel.dart';
import 'package:home_chef/Model/notification_model.dart';
import 'package:home_chef/Model/user_Model.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:home_chef/user_screen/home/cubit/states.dart';
import 'package:path/path.dart' ;

class DrawerCubit extends Cubit<DrawerStates> {
  DrawerCubit() : super(DrawerInitialStateStates());

  static DrawerCubit get(context) => BlocProvider.of(context);

// for put to update information profile
  Future<void> putToUpdateInformationProfile({
    //for personal information
  final   String ?fullName,
  final   String ?phoneNumber,
  final   String ?description,
  final   String ?profileImage,
//for address
  final   String ?address,
  final   String ?appartment,
  final   String ?labelAs,

  })
  async {
    emit(PutUpdateProfileLoadingState());
    print("PutUpdateProfileLoadingState");
    Map<String, dynamic> data = {};
    if (fullName!.isNotEmpty) data['fullName'] = fullName;
    if (phoneNumber!.isNotEmpty) data['phoneNumber'] = phoneNumber;
    if (description!.isNotEmpty) data['description'] = description;
    if (image.isNotEmpty) data['profileImage'] = profileImage;
    await  DioHelper.putData(
      url: '/user',
        token: CacheHelper.getData(key: "accessToken"),
        data: data
    ).then((value) {
      print("Response received");
      print("Data: ${value.data}");
         // nameUser = value.data["fullName"] ?? '';
         // imageProfile=value.data["profileImage"]??'';
         // phoneNumberUser=value.data["phoneNumber"]??'';
         // bioUser=value.data["description"]??'';
      print("PutUpdateProfileSuccessState");
      emit(PutUpdateProfileSuccessState(value.data));
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("PutUpdateProfileErrorState");
      emit(PutUpdateProfileErrorState(error));
    });
  }

 //for upload image
  String image="";
  Future<void> postImageAsFile(File images) async {
    emit(PostFileLoadStateStates());
    print("PostFileLoadStateStates");
    print(images);
    FormData formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(images.path, filename: images.path.split('/').last),
    });

    await  DioHelper.postDataWithFormData(
        url: '/upload/profile-image',
        data: formData,
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);


      final responseData = value.data as Map<String, dynamic>;

      String originalName = responseData['originalname'];
      String filePath = responseData['path'];
      image = filePath;

      print("PostFileSucssessfullStateStates");
      emit(PostFileSucssessfullStateStates());
    }).catchError((error) {
      print(error.toString());
      print("PostFileErrorStateStates");

      int statusCode = -1;
      String errorMessage = "خطأ غير متوقع";

      if (error is DioError) {
        statusCode = error.response?.statusCode ?? -1;
        errorMessage = error.response?.data['message'] ?? "حدث خطأ أثناء رفع الملف";
      }

      emit(PostFileErrorStateStates(statusCode, errorMessage));
    });
  }

// for add address

  Future<void> postNewAddress({

    final   String ?address,
    final   String ?appartment,
    final   String ?labelAs,

  })
  async {
    emit(AddAddressLoadStateStates());
    print("AddAddressLoadStateStates");

    await  DioHelper.putData(
        url: '/user',
        token: CacheHelper.getData(key: "accessToken"),
        data: {
          "address":address,
          "appartment":appartment,
          "labelAs":labelAs

        }
    ).then((value) {


      print("AddAddressSucssessStateStates");
      emit(AddAddressSucssessfullStateStates());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("AddAddressErrorStateStates");
      emit(AddAddressErrorStateStates(error));
    });
  }

  //for get address by user
  List<AddressModel>address=[];
  Future<void> getAddressForUserBYId({required String idUser}) async {
    emit(GetAddressLoadStateStates());
    print("GetAddressLoadStateStates");

    await  DioHelper.getData(
      url: '/user/$idUser',
    ).then((value) {
      print(value.data);

      address = List<AddressModel>.from(
        value.data.map((item) => AddressModel.fromJson(item)),
      );

      print("GetAddressSucssessfullStateStates");
      emit(GetAddressSucssessfullStateStates());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("GetAddressErrorStateStates");
      emit(GetAddressErrorStateStates(error));
    });
  }

  //for delete address

  Future<void> deleteAddress({required addressId})async {
     {
      emit(DeleteAddressLoadStateStates());
      print("DeleteAddressLoadStateStates");

      await  DioHelper.deletePost(
          url: '/address',
        token: CacheHelper.getData(key: "accessToken"),

      ).then((value) {


        print("DeleteAddressSucssessStateStates");
        emit(DeleteAddressSucssessfullStateStates());
      }).catchError((error) {
        int statusCode = error.response?.statusCode ?? -1;
        print("DeleteAddressErrorStateStates");
        emit(DeleteAddressErrorStateStates(error));
      });
    }
  }



  //for get notification by user
  List<NotificationModelS>notification=[];
  Future<void> getNotificationForUserBYId() async {
    emit(GetNotificationLoadStateStates());
    print("GetNotificationLoadStateStates");

    await  DioHelper.getData(
      url: '/notification/${CacheHelper.getData(key: "id")}',
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);

      notification = List<NotificationModelS>.from(
        value.data.map((item) => NotificationModelS.fromJson(item)),
      );

      print("GetNotificationSucssessfullStateStates");
      emit(GetNotificationSucssessfullStateStates());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("GetNotificationErrorStateStates");
      emit(GetNotificationErrorStateStates(error));
    });
  }

  // for get user information by id
  // ChefModel? chefModel;
  // UserModel? userModel;
  // DeliveryModel? deliveryModel;
  // Future<void> getInformationUserByIdDrawer({required String idChef,required String role}) async {
  //   emit(UserInformationByIdLoadingState());
  //   print("UserInformationByIdLoadingState");
  //
  //   await  DioHelper.getData(
  //     url: '/user/$idChef',
  //   ).then((value) {
  //
  //     print(value.data);
  //     if (role == "chef") {
  //       chefModel = ChefModel.fromJson(value.data);
  //     } else if (role == "user") {
  //       userModel = UserModel.fromJson(value.data);
  //     } else if (role == "delivery") {
  //       deliveryModel = DeliveryModel.fromJson(value.data);
  //     }
  //
  //     print("UserInformationByIdSuccessState");
  //     emit(UserInformationByIdSuccessState());
  //   }).catchError((error) {
  //     int statusCode = error.response?.statusCode ?? -1;
  //     print("UserInformationByIdErrorState");
  //     emit(UserInformationByIdErrorState(error));
  //   });
  // }

}