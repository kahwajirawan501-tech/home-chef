import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/CartMealModel.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';

import '../../../shared/components/constant.dart' show token;


class CartCubit extends Cubit<CartStates> {
  CartCubit() : super(CartInitialStateStates());

  static CartCubit get(context) => BlocProvider.of(context);
  List<CartMealModel> cartList = [];

  int returnTotalPriceForAllMeals() {
    return cartList.fold(0, (sum, meal) => sum + (meal.totalPrice ?? 0));
  }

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


  void updateMealQuantity({
    required int index,
    required int newQuantity,
    required int newTotalPrice,
  }) {
    cartList[index].quantity = newQuantity;
    cartList[index].totalPrice = newTotalPrice;
    emit(CartUpdateSuccessState());
  }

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
}
