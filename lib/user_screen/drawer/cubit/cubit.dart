import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:home_chef/Model/addressModel.dart';
import 'package:home_chef/Model/chefModel.dart';
import 'package:home_chef/Model/deliveryModel.dart';
import 'package:home_chef/Model/history_order.dart';
import 'package:home_chef/Model/notificationModel.dart';
import 'package:home_chef/Model/notification_model.dart';
import 'package:home_chef/Model/orderDelivery.dart';
import 'package:home_chef/Model/order_going.dart';
import 'package:home_chef/Model/user_Model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:home_chef/user_screen/home/cubit/states.dart';
import 'package:path/path.dart' ;
import 'package:google_maps_flutter/google_maps_flutter.dart';
class DrawerCubit extends Cubit<DrawerStates> {
  DrawerCubit() : super(DrawerInitialStateStates());

  static DrawerCubit get(context) => BlocProvider.of(context);
  LatLng? selectedLocation;
  GoogleMapController? mapController;

  void setMapController(GoogleMapController controller,context) {
    mapController = controller;
    getCurrentLocation(context); // استدعاء جلب الموقع فور إنشاء الخريطة
  }

 //  Future<void> getCurrentLocation() async {
 //    bool serviceEnabled;
 //    LocationPermission permission;
 // emit(LocationLoadState());
 //    // تحقق من تفعيل خدمة الموقع
 //    serviceEnabled = await Geolocator.isLocationServiceEnabled();
 //    if (!serviceEnabled) {
 //      showToast(text: "الرجاء تفعيل الموقع", state: ToastStates.EROOR);
 //      return;
 //    }
 //
 //    // تحقق من الصلاحيات
 //    permission = await Geolocator.checkPermission();
 //    if (permission == LocationPermission.denied) {
 //      permission = await Geolocator.requestPermission();
 //      if (permission == LocationPermission.denied) {
 //        showToast(text: "تم رفض إذن الموقع", state: ToastStates.EROOR);
 //        return;
 //      }
 //    }
 //
 //    if (permission == LocationPermission.deniedForever) {
 //      showToast(text: "إذن الموقع مرفوض دائمًا", state: ToastStates.EROOR);
 //      return;
 //    }
 //
 //    // جلب الموقع
 //    Position position = await Geolocator.getCurrentPosition(
 //      desiredAccuracy: LocationAccuracy.high,
 //    );
 //
 //    selectedLocation = LatLng(position.latitude, position.longitude);
 //    emit(LocationUpdatedState());
 //
 //    // تحريك الكاميرا إلى الموقع الحالي
 //    if (mapController != null) {
 //      mapController!.animateCamera(
 //        CameraUpdate.newLatLngZoom(selectedLocation!, 14),
 //      );
 //    }
 //  }
 //












// for put to update information profile

  Future<void> getCurrentLocation(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    emit(LocationLoadState());

    // التحقق من تفعيل خدمة الموقع
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // إظهار Dialog لطلب تفعيل الموقع
      await showDialog(

        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: AppColor.backgroundColor,
          title: Text("خدمة الموقع غير مفعلة"),
          content: Text("يرجى تفعيل خدمة الموقع من إعدادات الجهاز."),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.pop(context); // إغلاق الـDialog

                await Geolocator.openLocationSettings(); // فتح إعدادات الموقع]

              },
              child: Text("فتح الإعدادات",style:AppTextStyles.appBarTextStyle,),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                Navigator.pop(context);
                // إغلاق الـDialog
              },
              child: Text("إلغاء",style:AppTextStyles.appBarTextStyle,),
            ),
          ],
        ),
      );
      return;
    }

    // التحقق من الصلاحيات
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // إظهار Dialog لطلب الإذن
        await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("إذن الموقع مرفوض"),
            content: Text("يرجى السماح للتطبيق بالوصول إلى الموقع."),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("حسناً"),
              ),
            ],
          ),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // إظهار Dialog يطلب من المستخدم تعديل الصلاحية من إعدادات التطبيق
      await showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("إذن الموقع مرفوض دائمًا"),
          content: Text("يرجى تعديل صلاحية الوصول للموقع من إعدادات التطبيق."),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await Geolocator.openAppSettings(); // فتح إعدادات التطبيق
              },
              child: Text("فتح الإعدادات"),
            ),
          ],
        ),
      );
      return;
    }

    // جلب الموقع
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    selectedLocation = LatLng(position.latitude, position.longitude);
    emit(LocationUpdatedState());

    // تحريك الكاميرا إلى الموقع الحالي
    if (mapController != null) {
      mapController!.animateCamera(
        CameraUpdate.newLatLngZoom(selectedLocation!, 14),
      );
    }
  }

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


  // for put to update address
  Future<void> putToUpdateAddress({
    required String idAddress,
    final   double ?lat,
    final   double ?lng,
    final   String ?appartment,
    final   String ?labelAs,

  })
  async {
    emit(PutUpdateLocationLoadingState());
    print("PutUpdateLocationLoadingState");
    Map<String, dynamic> data = { };
    if (lat!=null) data['lat'] = lat;
    if (lng!=null) data['lng'] = lng;
    if (appartment!.isNotEmpty) data['appartment'] = appartment;
    if (labelAs!.isNotEmpty) data['labelAs'] = labelAs;
print(lat);
    print(lng);
    print(appartment);
    print(labelAs);

       await  DioHelper.putData(
        url: '/user/${CacheHelper.getData(key: "id")}/addresses/$idAddress',
           token: CacheHelper.getData(key: "accessToken"),
        data: data
    ).then((value) {
      print("Response received");
      print("Data: ${value.data}");
          print("PutUpdateLocationSuccessState");
      emit(PutUpdateLocationSuccessState(value.data));
    }).catchError((error) {
      print(error.toString());
      int statusCode = error.response?.statusCode ?? -1;
      print("PutUpdateLocationErrorState");
      emit(PutUpdateLocationErrorState(error));
    });
  }

// for add address

  Future<void> postNewAddress({
    final String? appartment,
    final String? labelAs,
    final double? lat,
    final double? lng,
  }) async {
    emit(AddAddressLoadStateStates());
    print("AddAddressLoadStateStates");
print(CacheHelper.getData(key: "id"));
print(lat);
print(lng);
print(appartment);
    print(labelAs);

    await DioHelper.postData(
      url: '/user/${CacheHelper.getData(key: "id")}/addresses',
      token: CacheHelper.getData(key: "accessToken"),
      data: {
        "lat": lat,
        "lng": lng,
        "appartment": appartment,
        "labelAs": labelAs,
      },
    ).then((value) {
      print("AddAddressSucssessStateStates");
      emit(AddAddressSucssessfullStateStates());
    }).catchError((error) {
      print("AddAddressErrorStateStates");
      print(error);
      //
      // if (error is DioException) {
      //   int statusCode = error.response?.statusCode ?? -1;
      //   print("Status code: $statusCode");
      //   emit(AddAddressErrorStateStates(error as int));
      // } else {
      //   print("Unknown error: $error");
        emit(AddAddressErrorStateStates(error.toString()));

    });
  }


  //for get address by user
  List<AddressModel>address=[];
  Future<void> getAddressForUserBYId() async {
    emit(GetAddressLoadStateStates());
    print("GetAddressLoadStateStates");

    await  DioHelper.getData(
      url: '/user/${CacheHelper.getData(key: "id")}/addresses',
      token: CacheHelper.getData(key: "accessToken"),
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
          url: '/user/${CacheHelper.getData(key: "id")}/addresses/$addressId',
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

//for get approved order
  List<OrderGoing>orderGoing=[];
  Future<void> getOrderGoing() async {
    emit(GetOrderGoingLoadStateStates());
    print("GetOrderGoingLoadStateStates");

    await  DioHelper.getData(
      url: '/order/accepted',
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);

      orderGoing = List<OrderGoing>.from(
        value.data.map((item) => OrderGoing.fromJson(item)),
      );

      print("GetOrderGoingSucssessfullStateStates");
      emit(GetOrderGoingSucssessfullStateStates());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("GetOrderGoingErrorStateStates");
      emit(GetOrderGoingErrorStateStates(error));
    });
  }

  List<HistoryOrder>historyOrder=[];
  Future<void> getHistory() async {
    emit(GetOrderHistoryLoadStateStates());
    print("GetOrderHistoryLoadStateStates");

    await  DioHelper.getData(
      url: '/order/my-orders',
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);

      historyOrder = List<HistoryOrder>.from(
        value.data.map((item) => HistoryOrder.fromJson(item)),
      );

      print("GetOrderHistorySucssessfullStateStates");
      emit(GetOrderHistorySucssessfullStateStates());
    }).catchError((error) {
    //  int statusCode = error.response?.statusCode ?? -1;
      print(error.toString());
      print("GetOrderHistoryErrorStateStates");
      emit(GetOrderHistoryErrorStateStates(error));
    });
  }

  Future<void> postRating({required List<Map<String, dynamic>> ratings}) async {
    emit(postRatingLoadStateStates());
    print("postRatingLoadStateStates");

    await  DioHelper.postDataUser(
      url: '/review',
      query: ratings,
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);



      print("postRatingSucssessfullStateStates");
      emit(postRatingSucssessfullStateStates());
    }).catchError((error) {
      int statusCode = error.response?.statusCode ?? -1;
      print("postRatingErrorStateStates");
      emit(postRatingErrorStateStates(error));
    });
  }

  Future<void> deletedDeliveredOrder({required String idOrder}) async {
    emit(DeletedOrderUserLoadingState());
    print("DeletedOrderUserLoadingState");

    await  DioHelper.putDataNoQuery(
        url: '/order/${idOrder}/hide-from-user',
        token: CacheHelper.getData(key: "accessToken")

    ).then((value) {
      print(value.data);

      print("DeletedOrderUserSucssessfullStateStates");
      emit(DeletedOrderUserSucssessfullStateStates());
    }).catchError((error) {
      print(error.toString());
      int statusCode = error.response?.statusCode ?? -1;
      print("DeletedOrderUserErrorStateStates");
      emit(DeletedOrderUserErrorStateStates(error));
    });
  }

}