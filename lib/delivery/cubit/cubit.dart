
import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geocode/geocode.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_chef/delivery/cubit/states.dart';
import 'package:home_chef/delivery/model/acceptOrder.dart';
import 'package:home_chef/delivery/model/pendingOrder.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:http/http.dart' as http;

class DeliveryCubit extends Cubit<DeliveryStates> {
  DeliveryCubit() : super(DeliveryInitialStateStates());

  static DeliveryCubit get(context) => BlocProvider.of(context);

// for get pendingOrder
  List<PendingOrder>pendingOrder=[];
  Future<void> getPendingOrderForDelivery() async {
    emit(PendingDeliveryLoadingState());
    print("PendingDeliveryLoadingState");

    await  DioHelper.getData(
      url: '/order/delivery/orders',
      token:
      CacheHelper.getData(key: "accessToken")
    ).then((value) {
      print(value.data);
      pendingOrder = List<PendingOrder>.from(
        value.data.map((item) => PendingOrder.fromJson(item)),
      );
      print("PendingDeliverySuccessState");
      emit(PendingDeliverySuccessState());
    }).catchError((error) {
      print(error.toString());
      //int statusCode = error.response?.statusCode ?? -1;
      print("PendingDeliveryErrorState");
      emit(PendingDeliveryErrorState(error));
    });
  }

// for get pendingOrder
List<AcceptOrder>acceptOrder=[];
Future<void> getAcceptOrderForDelivery({required String idDelivery}) async {
  emit(AcceptDeliveryLoadingState());
  print("AcceptDeliveryLoadingState");

  await  DioHelper.getData(
    url: '/order/delivery/accepted/${CacheHelper.getData(key: "id")}',

      token:
      CacheHelper.getData(key: "accessToken")
  ).then((value) {
    print(value.data);
    acceptOrder = List<AcceptOrder>.from(
      value.data.map((item) => AcceptOrder.fromJson(item)),
    );
    print("AcceptDeliverySuccessState");
    emit(AcceptDeliverySuccessState());
  }).catchError((error) {
    print(error.toString());

    int statusCode = error.response?.statusCode ?? -1;
    print("AcceptDeliveryErrorState");
    emit(AcceptDeliveryErrorState(error));
  });
}




Future<void> putAcceptOrder({required String idOrder}) async {
  emit(AcceptOrderDeliveryLoadingState());
  print("AcceptOrderDeliveryLoadingState");

  await  DioHelper.putData(
      url: '/order/${idOrder}/accept-delivery',
      token: CacheHelper.getData(key: "accessToken")
,
    data: {
  "deliveryPersonId": CacheHelper.getData(key: "id")
  }
  ).then((value) {
    print(value.data);

    print("AcceptOrderDeliverySuccessState");
    emit(AcceptOrderDeliverySuccessState());
  }).catchError((error) {
    print(error.toString());

    int statusCode = error.response?.statusCode ?? -1;
    print("AcceptOrderDeliveryErrorState");
    emit(AcceptOrderDeliveryErrorState(error));
  });
}


Future<void> putMarkPickedUpOrder({required String idOrder}) async {
  emit(MarkPickedUpOrderLoadingState());
  print("MarkPickedUpOrderLoadingState");

  await  DioHelper.putData(
      url: '/order/${idOrder}/mark-picked-up',
      token: CacheHelper.getData(key: "accessToken")
      ,
      data: {
        "deliveryPersonId": idOrder
      }
  ).then((value) {
    print(value.data);

    print("MarkPickedUpOrderSuccessState");
    emit(MarkPickedUpOrderSuccessState());
  }).catchError((error) {
    print(error.toString());

    int statusCode = error.response?.statusCode ?? -1;
    print("MarkPickedUpOrderErrorState");
    emit(MarkPickedUpOrderErrorState(error));
  });
}


Future<void> putMarkDeliveredOrder({required String idOrder}) async {
  emit(MarkDeliveredOrderLoadingState());
  print("MarkDeliveredOrderLoadingState");

  await  DioHelper.putData(
      url: '/order/${idOrder}/mark-delivered',
      token: CacheHelper.getData(key: "accessToken")
      ,
      data: {
        "deliveryPersonId": CacheHelper.getData(key: "id")
      }
  ).then((value) {
    print(value.data);

    print("MarkDeliveredOrderSuccessState");
    emit(MarkDeliveredOrderSuccessState());
  }).catchError((error) {
    print(error.toString());

    int statusCode = error.response?.statusCode ?? -1;
    print("MarkDeliveredOrderErrorState");
    emit(MarkDeliveredOrderErrorState(error));
  });
}


  Future<void> deletedAcceptedOrder({required String idOrder}) async {
    emit(DeletedDeliveryLoadingState());
    print("DeletedDeliveryLoadingState");

    await  DioHelper.putDataNoQuery(
        url: '/order/${idOrder}/hide-from-delivery',
        token: CacheHelper.getData(key: "accessToken")

    ).then((value) {
      print(value.data);

      print("DeletedDeliverySuccessState");
      emit(DeletedDeliverySuccessState());
    }).catchError((error) {
      print(error.toString());

      int statusCode = error.response?.statusCode ?? -1;
      print("DeletedDeliveryErrorState");
      emit(DeletedDeliveryErrorState(error));
    });
  }




}

Future<String> getDetailedAddressFromLatLng(LatLng position) async {
  try {
    final url = Uri.parse(
        "https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=${position.latitude}&lon=${position.longitude}");

    final response = await http.get(url, headers: {
      "User-Agent": "FlutterApp (youremail@example.com)" // ضروري لـ Nominatim
    });

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final address = data["address"];

      final houseNumber = address["house_number"];   // رقم البناء
      final road = address["road"];                 // الشارع
      final neighbourhood = address["neighbourhood"]; // الجوار
      final suburb = address["suburb"];             // الحي: عين ترما
      final city = address["city"] ?? address["town"] ?? address["village"];
      final state = address["state"];
      final country = address["country"];

      // ندمج الأجزاء المتوفرة فقط
      final parts = [
        if (houseNumber != null) "${"Building number".tr}$houseNumber",
        if (road != null) "${"Street".tr}$road",
        if (neighbourhood != null) "${"Neighbor".tr}$neighbourhood",
        if (suburb != null) "$suburb",
        if (city != null) "$city",
        if (state != null) "$state",
        if (country != null) "$country",
      ];

      return parts.join("، ");
    } else {
      print("Nominatim status error: ${response.statusCode}");
      return "فشل في تحميل العنوان";
    }
  } catch (e) {
    print("Nominatim exception: $e");
    return "خطأ في تحميل العنوان";
  }
}
