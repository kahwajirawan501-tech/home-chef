
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_chef/Model/orderDelivery.dart';
import 'package:home_chef/Model/order_going.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/build_button_component.dart';
import 'package:home_chef/user_screen/my_orders/orderModel.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/cubit.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';

Widget buildMYDeliveryList(List<Orderdelivery> orders,context, {required bool isOngoing}) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
    itemCount: orders.length,
    itemBuilder: (context, index) {
      final order = orders[index];
      return Column(
        children: [
          buildMyDeliveryCard(order,context ,isOngoing: isOngoing),
          SizedBox(height: 16.h),
        ],
      );
    },
  );
}

Widget buildMyDeliveryCard(Orderdelivery order, context, {required bool isOngoing}) {
  Color? statusColor;
  if (order.status == 'Completed') {
    statusColor = Colors.green;
  } else if (order.status == 'Canceled') {
    statusColor = Colors.red;
  }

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
                        item.meal!.photos![0],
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
                          'Quantity: ${item.quantity} | Price: ${item.meal!.price} SYP',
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
                  text: 'Track Order',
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
                          child: TrackingOrderPage(orderId:order.sId.toString() ,lat:order.address!.lat! ,lng:order.address!.lng !),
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
