import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/CartMealModel.dart';
import 'package:home_chef/Model/OrderDepositModel.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';

import '../../../shared/components/constant.dart' show token;


class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitialStateStates());

  static CartCubit get(context) => BlocProvider.of(context);
  List<CartMealModel> cartList = [];

  // function to return total price of order
  int returnTotalPriceForAllMeals() {
    return cartList.fold(0, (sum, meal) => sum + (meal.totalPrice ?? 0));
  }
  //function to add a cartList
  void addMealToCart(CartMealModel meal) {
    try {
      emit(CartLoadingState());
      print("CartLoadingState");
      cartList.add(meal);
      emit(CartSuccessState());
      print("CartSuccessState");
    } catch (e) {

      emit(CartErrorState(e.toString()));
      print("CartErrorState");

    }
  }
  // function to remove order from cart
  void removeMealFromCart(int index) {
    try {
      emit(CartRemoveLoadingState());
      if (index >= 0 && index < cartList.length) {
        cartList.removeAt(index);
        emit(CartRemoveSuccessState());
      } else {
        emit(CartRemoveErrorState("الفهرس غير صالح"));
      }
    } catch (e) {
      emit(CartRemoveErrorState(e.toString()));
    }
  }

  //for update quantity , total price
  void updateMealQuantity({
    required int index,
    required int newQuantity,
    required int newTotalPrice,
  }) {
    cartList[index].quantity = newQuantity;
    cartList[index].totalPrice = newTotalPrice;

    emit(CartUpdateSuccessState());
  }
  //api  In order to request a scheduled order
  Future<void> postOrderScheduled({
  required String type,
    required String date,
    required String time,
    required String address,
    required String deliveryMethod,



  })
  async {
    List<Map<String, dynamic>> items = cartList
        .where((meal) => meal.idMeals != null && meal.quantity != null)
        .map((meal) => {
      "meal": meal.idMeals!,
      "quantity": meal.quantity!,
      "note":meal.note
    })
        .toList();
    emit(OrderLoadingState());
    print("OrderLoadingState");
    print(items);
    print(type);
    print(date);
    print(time);
    await  DioHelper.postData(
        url: '/order',
        token: CacheHelper.getData(key: "accessToken"),

        data: {
            "type": type,
            "date": date,
            "time": time,
            "addressId": address,
            "deliveryMethod": deliveryMethod,
            "items": items,

        }
    ).then((value) {


      print("OrderSuccessState");
      emit(OrderSuccessState());

      items.clear();
      cartList.clear();
    }).catchError((error) {
      print(error.toString());
      int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      emit(OrderErrorState(error));
    });
  }
  //api  In order to request a direct order
  Future<void> postOrderDirect({
    required String type,
    required String address,
    required String deliveryMethod,
  })
  async {
    List<Map<String, dynamic>> items = cartList
        .where((meal) => meal.idMeals != null && meal.quantity != null)
        .map((meal) => {
      "meal": meal.idMeals!.toString(),
      "quantity": meal.quantity!,
      "note":meal.note.toString()
    })
        .toList();
    print(items);
print(type);
print(address);
print(deliveryMethod);
    emit(OrderLoadingState());
    print("OrderLoadingState");

    await  DioHelper.postData(
        url: '/order',
        token: CacheHelper.getData(key: "accessToken"),
        data: {
          "type": type,//with_delivery,without_delivery
          "addressId": address,

          "deliveryMethod": deliveryMethod,
         "items":items
    ,
        }
    ).then((value) {

      print("OrderSuccessState");
      emit(OrderSuccessState());
      items.clear();
      cartList.clear();

    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      print(error.toString());
      emit(OrderErrorState(error));
    });
  }

  //Api to bring the orders that need a receipt.

  List<OrderForDepositModel> cartListDepositThreshold = [
  ];


  Future<void> getDepositOrderForPaymentReceiptRaised()
  async {

    emit(DepositForOkyOrderLoadingState());
    print("DepositForOkyOrderLoadingState");

    await  DioHelper.getData(
        url: '/order/waiting-deposit',
        token: CacheHelper.getData(key: "accessToken"),

    ).then((value) {
     cartListDepositThreshold = List<OrderForDepositModel>.from(
         value.data.map((item) => OrderForDepositModel.fromJson(item)));

      print("DepositForOkyOrderSuccessState");
      emit(DepositForOkySuccessState());


    }).catchError((error) {
      //int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      print(error.toString());
      emit(DepositForOkyOrderErrorState(error));
    });
  }

  //for upload image
  String image="";
  String idOrderDeposit="";
  Future<void> postImageAsFileForDeposit(File images,String idOrder) async {
    emit(PostImageAsFileForDepositLoadStateStates());
    print("PostImageAsFileForDepositLoadStateStates");
    print(images);
    FormData formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(images.path, filename: images.path.split('/').last),
    });

    await  DioHelper.postDataWithFormData(
      url: '/upload/deposit',
      data: formData,
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);


      final responseData = value.data as Map<String, dynamic>;

      String originalName = responseData['originalname'];
      String filePath = responseData['path'];
      image = filePath;
      idOrderDeposit=idOrder;
      print("PostImageAsFileForDepositSuccessState");
      emit(PostImageAsFileForDepositSuccessState());
    }).catchError((error) {
      print(error.toString());
      print("PostFileErrorStateStates");

      int statusCode = -1;
      String errorMessage = "خطأ غير متوقع";

      if (error is DioError) {
        statusCode = error.response?.statusCode ?? -1;
        errorMessage = error.response?.data['message'] ?? "حدث خطأ أثناء رفع الملف";
      }

      emit(PostImageAsFileForDepositOrderErrorState(statusCode));
    });
  }

  //for add image deposit
  Future<void> putImageForDeposit(String images,String idOrder) async {
    emit(PutImageForDepositLoadStateStates());
    print("PutImageForDepositLoadStateStates");

    await  DioHelper.putData(
      url: '/order/${idOrder}/deposit-receipt',
      data: {
        "imagePath":images
      },
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {

      print("PutImageForDepositSuccessState");
      emit(PutImageForDepositSuccessState());
    }).catchError((error) {
      print(error.toString());
      print("PutImageForDepositOrderErrorState");

      int statusCode = -1;
      String errorMessage = "خطأ غير متوقع";

      if (error is DioError) {
        statusCode = error.response?.statusCode ?? -1;
        errorMessage = error.response?.data['message'] ?? "حدث خطأ أثناء رفع صورة";
      }

      emit(PutImageForDepositOrderErrorState(statusCode));
    });
  }


}
