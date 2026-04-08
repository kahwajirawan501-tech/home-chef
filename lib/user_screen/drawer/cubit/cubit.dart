import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart ' as t;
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
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/splash_screen/splashScreen.dart';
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

  bool _isLocationDialogOpen = false;

  Future<void> _showSingleDialog({
    required BuildContext context,
    required Widget dialog,
  }) async {
    if (_isLocationDialogOpen) return;
    _isLocationDialogOpen = true;

    await showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true, // مهم حتى يغلق أي Dialog على مستوى الـ root
      builder: (_) => dialog,
    );

    _isLocationDialogOpen = false;
  }

  void _closeAnyDialog(BuildContext context) {
    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }


  Future<void> getCurrentLocation(BuildContext context) async {
    bool serviceEnabled;
    LocationPermission permission;

    emit(LocationLoadState());

    try {
      // التحقق من الصلاحيات
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          await _showSingleDialog(
            context: context,
            dialog: AlertDialog(
              title: Text("So the site is rejected.".tr),
              content: Text("Please allow the app to access the location.".tr),
              actions: [
                TextButton(
                  onPressed: () => _closeAnyDialog(context),
                  child: Text("Okay".tr),
                ),
              ],
            ),
          );
          emit(LocationErrorState("permission_denied"));
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        await _showSingleDialog(
          context: context,
          dialog: AlertDialog(
            title: Text("So the site is always rejected.".tr),
            content: Text("Please adjust the access permissions for the site in the app settings.".tr),
            actions: [
              TextButton(
                onPressed: () async {
                  _closeAnyDialog(context);
                  await Geolocator.openAppSettings();
                },
                child: Text("Open settings".tr),
              ),
            ],
          ),
        );
        emit(LocationErrorState("permission_denied_forever"));
        return;
      }

      // التحقق من تفعيل خدمة الموقع
      serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        await _showSingleDialog(
          context: context,
          dialog: AlertDialog(
            backgroundColor: AppColor.backgroundColor,
            title: Text("The site service is not activated.".tr),
            content: Text("Please activate the location service from the device settings.".tr),
            actions: [
              TextButton(
                onPressed: () async {
                  _closeAnyDialog(context);
                  await Geolocator.openLocationSettings();
                },
                child: Text("Open settings".tr, style: AppTextStyles.appBarTextStyle),
              ),
              TextButton(
                onPressed: () => _closeAnyDialog(context),
                child: Text("Cancel".tr, style: AppTextStyles.appBarTextStyle),
              ),
            ],
          ),
        );
        emit(LocationErrorState("service_disabled"));
        return;
      }

      // جلب الموقع
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      selectedLocation = LatLng(position.latitude, position.longitude);
      emit(LocationUpdatedState());

      // تحريك الكاميرا
      if (mapController != null) {
        mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(selectedLocation!, 14),
        );
      }
    } catch (e) {
      emit(LocationErrorState(e.toString()));
    }
  }

  Future<void> putToUpdateInformationProfile({
    //for personal information
  final   String ?fullName,
  final   String ?phoneNumber,
  final   String ?description,
  final   String ?profileImage,
  final String ?role  ,
//for address
  final   String ?address,
  final   String ?appartment,
  final   String ?labelAs,

  })
  async {
    emit(PutUpdateProfileLoadingState());
    print("PutUpdateProfileLoadingState");
    Map<String, dynamic> data = {};
    String roleUrl;
    if (fullName != null && fullName.isNotEmpty) data['fullName'] = fullName;
    if (phoneNumber != null && phoneNumber.isNotEmpty) data['phoneNumber'] = phoneNumber;
    if (description != null && description.isNotEmpty) data['description'] = description;
    if (profileImage != null && profileImage.isNotEmpty) data['profileImage'] = profileImage;
    if(role=="delivery"){
    roleUrl='/user/delivery';
  }else{
    roleUrl='/user';
  }
print(roleUrl);

    await  DioHelper.putData(
      url:roleUrl,
        token: CacheHelper.getData(key: "accessToken"),
        data: data
    ).then((value) {
      print("Response received");
      print("Data: ${value.data}");

      print("PutUpdateProfileSuccessState");
      emit(PutUpdateProfileSuccessState(value.data));
    }).catchError((error) {
      print(error.toString());
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("PutUpdateProfileErrorState");
      emit(PutUpdateProfileErrorState(message));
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

      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }

      emit(PostFileErrorStateStates(message));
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
         String message = 'Unexpected error occurred';

         if (error.response != null && error.response?.data != null) {
           message = error.response?.data['message'] ?? message;
         }

         print("PutUpdateLocationErrorState");
      emit(PutUpdateLocationErrorState(message));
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
      final data = value.data;
      final deliveryAvailable = data['address']['deliveryAvailable'] as bool;

      print("AddAddressSucssessStateStates");
      emit(AddAddressSucssessfullStateStates(deliveryAvailable:deliveryAvailable ));
    }).catchError((error) {
      print("AddAddressErrorStateStates");
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
        emit(AddAddressErrorStateStates(message));

    });
  }


  //for get address by user
  List<AddressModel>address=[];
  Future<void> getAddressForUserBYId() async {
    emit(GetAddressLoadStateStates());
    print("GetAddressLoadStateStates");
print(CacheHelper.getData(key: "id"));
print(CacheHelper.getData(key: "accessToken"));
    await  DioHelper.getData(
      url: '/user/${CacheHelper.getData(key: "id")}/addresses',
     token: CacheHelper.getData(key:"accessToken"),
    ).then((value) {
      print(value.data);

      address = List<AddressModel>.from(
        value.data.map((item) => AddressModel.fromJson(item)),
      );

      print("GetAddressSucssessfullStateStates");
      emit(GetAddressSucssessfullStateStates());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("GetAddressErrorStateStates");
      emit(GetAddressErrorStateStates(message));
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
        String message = 'Unexpected error occurred';

        if (error.response != null && error.response?.data != null) {
          message = error.response?.data['message'] ?? message;
        }
        print("DeleteAddressErrorStateStates");
        emit(DeleteAddressErrorStateStates(message));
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
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("GetNotificationErrorStateStates");
      emit(GetNotificationErrorStateStates(message));
    });
  }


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
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("GetOrderGoingErrorStateStates");
      emit(GetOrderGoingErrorStateStates(message));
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
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("GetOrderHistoryErrorStateStates");
      emit(GetOrderHistoryErrorStateStates(message));
    });
  }

  Future<void> postRating({required List<Map<String, dynamic>> ratings}) async {
    emit(postRatingLoadStateStates());
    print("postRatingLoadStateStates");

    await  DioHelper.postData(
      url: '/review/batch',
      data: {'reviews': ratings},              // << here
      token: CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);
      print("postRatingSucssessfullStateStates");
      emit(postRatingSucssessfullStateStates());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("postRatingErrorStateStates");
      emit(postRatingErrorStateStates(message));
    });
  }

  Future<void> deletedDeliveredOrder({required String idOrder}) async {
    emit(DeletedOrderUserLoadingState());
    print("DeletedOrderUserLoadingState");

    await  DioHelper.putDataNoQuery(
        url: '/order/${idOrder}/hide-from-user',
        token: CacheHelper.getData(key: "accessToken")

    ).then((value) {
      //print(value.data);

      print("DeletedOrderUserSucssessfullStateStates");
      emit(DeletedOrderUserSucssessfullStateStates());
    }).catchError((error) {
      print(error.toString());
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }      print("DeletedOrderUserErrorStateStates");
      emit(DeletedOrderUserErrorStateStates(message));
    });
  }

}