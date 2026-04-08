import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/CartMealModel.dart';
import 'package:home_chef/Model/OrderDepositModel.dart';
import 'package:home_chef/Model/Review.dart';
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

    await  DioHelper.postData(
        url: '/order',
        token: CacheHelper.getData(key: "accessToken"),

        data: {
          "type":type,
          "date":date,
          "addressId":address,
          "time":time,
          "deliveryMethod":deliveryMethod
          ,"items":items

        }
    ).then((value) {


      print("OrderSuccessState");
      emit(OrderSuccessState());

      items.clear();
      cartList.clear();
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      print(error.toString());
      emit(OrderErrorState(message));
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


    emit(OrderLoadingState());
    print("OrderLoadingState");

    await  DioHelper.postData(
        url: '/order',
        token: CacheHelper.getData(key: "accessToken"),
        data: {
          "type":type,
           "addressId":address,
          "deliveryMethod":deliveryMethod,
          "items":items
        }
    ).then((value) {

      print("OrderSuccessState");
      emit(OrderSuccessState());
      items.clear();
      cartList.clear();

    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      print(error.toString());
      emit(OrderErrorState(message));
    });

  }
  //api  In order to request a scheduled order
  Future<void> postOrderScheduledWithoutDelivery({
    required String type,
    required String date,
    required String time,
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
    await  DioHelper.postData(
        url: '/order',
        token: CacheHelper.getData(key: "accessToken"),

        data: {
          "type":type,
          "date":date,
          "time":time,
          "deliveryMethod":deliveryMethod,
          "items":items

        }
    ).then((value) {


      print("OrderSuccessState");
      emit(OrderSuccessState());

      items.clear();
      cartList.clear();
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      print(error.toString());
      emit(OrderErrorState(message));
    });

  }
  //api  In order to request a direct order
  Future<void> postOrderDirectWithoutDelivery({
    required String type,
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


    emit(OrderLoadingState());
    print("OrderLoadingState");

    await  DioHelper.postData(
        url: '/order',
        token: CacheHelper.getData(key: "accessToken"),
        data: {
          "type":type,
          "deliveryMethod":deliveryMethod,
          "items":items

        }
    ).then((value) {

      print("OrderSuccessState");
      emit(OrderSuccessState());
      items.clear();
      cartList.clear();

    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      print("OrderErrorState");
      print(error.toString());
      emit(OrderErrorState(message));
    });

  }

  //Api to bring the orders that need a receipt.

  List<OrderForDepositModel> cartListDepositThreshold = [
  ];
//state =>waiting_deposit بدها نرفع وصل

  Future<void> getDepositOrderForPaymentReceiptRaised()
  async {

    emit(DepositForOkyOrderLoadingState());
    print("DepositForOkyOrderLoadingState");

    await  DioHelper.getData(
        url: '/order/before-accept',
        token: CacheHelper.getData(key: "accessToken"),

    ).then((value) {
     cartListDepositThreshold = List<OrderForDepositModel>.from(
         value.data.map((item) => OrderForDepositModel.fromJson(item)));

      print("DepositForOkyOrderSuccessState");
      emit(DepositForOkySuccessState());


    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      //int statusCode = error.response?.statusCode ?? -1;
      print("OrderErrorState");
      print(error.toString());
      emit(DepositForOkyOrderErrorState(message));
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

      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }


      emit(PostImageAsFileForDepositOrderErrorState(message));
    });
  }

  //for add image deposit
  Future<void> putImageForDeposit(String images,String idOrder) async {
    emit(PutImageForDepositLoadStateStates());
    print("PutImageForDepositLoadStateStates");
    print(images);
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
      String message = 'Unexpected error occurred';

      if (error is DioException) {
        if (error.response != null) {
          final data = error.response?.data;

          // إذا data Map
          if (data is Map && data.containsKey('message')) {
            message = data['message'];
          }
          // إذا data String
          else if (data is String) {
            message = data;
          } else {
            message = "Server returned status code ${error.response?.statusCode}";
          }
        }
      }

      print(error.toString());
      print("PutImageForDepositOrderErrorState: $message");
      emit(PutImageForDepositOrderErrorState(message));  });
  }

  List<Reviews>review=[];
  Future<void> getReviewForMeal({required String idMeals}) async {
    emit(GetReviewMealLoadingState());
    print("GetReviewMealLoadingState");

    await DioHelper.getData(
      url: '/review/meal/$idMeals',
    ).then((value) {
      print("reviews");
      print(value.data);

      // التأكد من أن 'reviews' تحتوي على البيانات بشكل صحيح
      review = List<Reviews>.from(
          value.data['reviews'].map((item) => Reviews.fromJson(item))
      );  // استخدام 'reviews' هنا بدلاً من 'review'

      // طباعة المراجعات
      print("Loaded reviews length: ${review.length}");


      print("GetReviewMealSuccessState");
      emit(GetReviewMealSuccessState());
    }).catchError((error) {
      emit(GetReviewMealErrorState(error));
    });
  }

}
