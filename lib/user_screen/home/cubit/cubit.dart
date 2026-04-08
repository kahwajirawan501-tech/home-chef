import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/Review.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/home/cubit/states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialStateStates());

  static HomeCubit get(context) => BlocProvider.of(context);


  // for get chef information by id

  Future<void> getInformationChefById({required String idChef}) async {
    emit(GetChefByIdLoadingState());
    print("GetChefByIdLoadingState");

    await  DioHelper.getData(
      url: '/user/{$idChef}',
    ).then((value) {
      print(value.data);
      print("GetChefByIdSuccessState");
      emit(GetChefByIdSuccessState());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("GetChefByIdErrorState");
      emit(GetChefByIdErrorState(error));
    });
  }



}