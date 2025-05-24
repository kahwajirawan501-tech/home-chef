import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/addressModel.dart';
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
      token: token,
      data: data
    ).then((value) {
      print("Response received");
      print("Data: ${value.data}");


      print("PutUpdateProfileSuccessState");
      emit(PutUpdateProfileSuccessState());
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
        token:token
    ).then((value) {
      print(value.data);

      List<dynamic> responseData = value.data;

      for (var fileData in responseData) {
        String originalName = fileData['originalname'];
        String filePath = fileData['path'];
        image=filePath;
      }

      print("PostFileSucssessfullStateStates");
      emit(PostFileSucssessfullStateStates());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print(error.toString());
      print("PostFileErrorStateStates");
      emit(PostFileErrorStateStates(statusCode,error.response.data['message']));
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
        token: token,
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
      url: '/user/{$idUser}',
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
          token: token,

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
}