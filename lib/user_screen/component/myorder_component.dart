
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_chef/Model/order_going.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/build_button_component.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/cubit.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';
import 'package:intl/intl.dart';

Widget buildMYOrdersList(List<OrderGoing> orders,context, {required bool isOngoing}) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
    itemCount: orders.length,
    itemBuilder: (context, index) {
      final order = orders[index];
      return Column(
        children: [
          buildMyOrderCard(order,context ,index,isOngoing: isOngoing),
          SizedBox(height: 16.h),
        ],
      );
    },
  );
}

Widget buildMyOrderCard(OrderGoing order, context, int index,{required bool isOngoing}) {
  Color? statusColor;
  if (order.status == 'Completed') {
    statusColor = Colors.green;
  } else if (order.status == 'Canceled') {
    statusColor = Colors.red;
  }
String? orderAtTime=order.createdAt;
DateTime dateTime = DateTime.parse(orderAtTime!).toLocal(); // لضبط التوقيت المحلي
String formatted = DateFormat('dd MMM, hh:mm a').format(dateTime);

 String? chefName=order.items![0].meal!.chefId!.fullName;
 String? chefProfileImage=order.items![0].meal!.chefId!.profileImage;
  String? deliveryFullName;
  String?phoneNumber;
  String?profileImage;
 if (order.deliveryPerson!=null){
   deliveryFullName=order.deliveryPerson!.fullName;
profileImage=order.deliveryPerson!.profileImage;
    phoneNumber=order.deliveryPerson!.phoneNumber;
 }

  final simplifiedItems = order.items
      ?.where((item) => item.meal != null && item.quantity != null)
      .map((item) => {
    'name': item.meal!.name,
    'quantity': item.quantity,
  })
      .toList();



  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    elevation: 0.0,
    color: AppColor.boxColors,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 16.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// تفاصيل الوجبات داخل الطلب
          ...order.items!.map((item) => Padding(
            padding: EdgeInsets.symmetric(vertical: 4.h),
            child: Row(
              children: [
                /// صورة وبيانات أساسية
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: item.meal!.photos!.isNotEmpty
                          ? Image.network(
                        api+item.meal!.photos![0],
                        width: 60, // ضع الحجم المناسب للصورة
                        height: 60,
                        fit: BoxFit.cover,
                      )
                          : Image.asset(
                        imageCopy,
                        width: 60, // نفس الحجم
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),

                SizedBox(width: 8.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.meal!.name.toString(),
                          style: AppTextStyles.textFieldStyle.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColor.textColorSearch)),
                      SizedBox(height: 2.h),
                      Text(
                          '${"Quantity: ".tr}${item.quantity} | ${"Price: ".tr}${item.meal!.price} ${"S.P".tr}',
                          style: AppTextStyles.textFieldStyle.copyWith(
                              fontWeight: FontWeight.normal,
                              color: Colors.grey[600])),
                    ],
                  ),
                )
              ],
            ),
          )),

          SizedBox(height: 12.h),

          /// الأزرار السفلية
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children:
                [
              buildButton(
                text: "Track Order".tr,
                bgColor: AppColor.primaryColor,
                textColor: Colors.white,
                onPressed: () {

                  final role = CacheHelper.getData(key: "role");
                  final userId = CacheHelper.getData(key: "id");
                  Navigator.push(

                    context,
                    MaterialPageRoute(
                      builder: (context) => BlocProvider<LocationCubit>(
                        create: (context) => LocationCubit(requestId:order.sId.toString(),userId: userId,role: role,userLocation:LatLng(order.address!.lat!, order.address!.lng !)  ),
                        child: TrackingOrderPage(orderId:order.sId.toString() ,
                            lat:order.address!.lat! ,
                            lng:order.address!.lng !,
                            formatted: formatted,
                          chefName: chefName,
                          chefProfileImage: chefProfileImage,
                          simplifiedItems: simplifiedItems,

                          phoneNumberUser:order.user!.phoneNumber?? "   ",
                          imageUser: order.user!.profileImage.toString(),
                          userName: order.user!.fullName,

                          deliveryFullName: deliveryFullName??" ",
                          imageDelivery:profileImage??" ",
                          phoneNumberDelivery:phoneNumber??" ",

                          StateOrder: order.status!,
                          indexOrder: index,
                        ),
                      ),
                    ),
                  );

                  // navigateTo(context: context, widget: TrackingOrderPage(orderId:order.sId.toString() ,lat:order.address!.lat! ,lng:order.address!.lng !,));
                },
              ),
            ]

          ),
        ],
      ),
    ),
  );
}
