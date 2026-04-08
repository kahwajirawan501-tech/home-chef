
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
  if (order.deliveryMethod == 'with_delivery') {
    statusColor = Colors.green;
  } else if (order.deliveryMethod == 'without_delivery') {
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
          order.deliveryMethod == 'with_delivery'?Text("with delivery".tr,
            style: AppTextStyles.textFieldStyle.copyWith(color: statusColor),):Text("without delivery".tr, style: AppTextStyles.textFieldStyle.copyWith(color: statusColor))
          ,
          SizedBox(height: 12.h),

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
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            "assets/images/Image.png",
                            fit: BoxFit.cover,
                            width: 60, // ضع الحجم المناسب للصورة
                            height: 60,
                          );
                        },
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
          order.deliveryMethod == 'with_delivery'?  Row(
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
                        //LocationCubit=>يأخذ رقم الطلب
                        //               نوع الطلب مع دلفري او لا
                        //           ومعرف المستخدم
                        //              الذي وضعه المستخدم  موقع التوصيل
                        //               هذول معلومات يلي بدو يعد ب joinOrderRoom

                      create: (context) => LocationCubit(requestId:order.sId.toString(),
                            deliveryMethod: order.deliveryMethod,
                            userId: userId,role: role,userLocation:
                            LatLng(order.address!.lat!, order.address!.lng !)  ),
                        child: TrackingOrderPage(
                          deliveryMethod: order.deliveryMethod!,

                          orderId:order.sId.toString() ,//معلرف الطلب
                            lat:order.address!.lat! ,//عنوان المكان الذي يجب التوصيل اليه
                            lng:order.address!.lng !,//

                            formatted: formatted,//تاريخ الطلب
                            chefName: chefName,//اسم الشيف
                           chefProfileImage: chefProfileImage,//صورة الشيف
                           simplifiedItems: simplifiedItems,//العناصر ضمن الطلب

//////////////////////////////////////////////////////////////////////////////////////////////
                          phoneNumberUser:order.user!.phoneNumber?? "   ",
                          imageUser: order.user!.profileImage.toString(),
                          userName: order.user!.fullName,
/////////////////////////////////////////////////////////////////////////////////////////////////

                          deliveryFullName: deliveryFullName??" ",//الشخص الذي سيوصل الطلب الى المستخدم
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

          ):
          Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children:
              [
                buildButton(
                  text: "Track Order".tr,
                  bgColor: AppColor.primaryColor,
                  textColor: Colors.white,
                    onPressed: () {

                      String? orderAtTime=order.createdAt;
                      DateTime dateTime = DateTime.parse(orderAtTime!).toLocal(); // لضبط التوقيت المحلي
                      String formatted = DateFormat('dd MMM, hh:mm a').format(dateTime);

                      String? chefName=order.items![0].meal!.chefId!.fullName;
                      String? chefProfileImage=order.items![0].meal!.chefId!.profileImage;


                      final simplifiedItems = order.items
                          ?.where((item) => item.meal != null && item.quantity != null)
                          .map((item) => {
                        'name': item.meal!.name,
                        'quantity': item.quantity,
                      })
                          .toList();
                      Navigator.push(

                        context,
                        MaterialPageRoute(
                          builder: (context) => BlocProvider<LocationCubit>(
                            //LocationCubit=>يأخذ رقم الطلب
                            //               نوع الطلب مع دلفري او لا
                            //           ومعرف المستخدم
                            //              الذي وضعه المستخدم  موقع التوصيل
                            //               هذول معلومات يلي بدو يعد ب joinOrderRoom
                            create: (context) => LocationCubit(
                                requestId:order.sId.toString(),
                               deliveryMethod: order.deliveryMethod,
                                userId:order.items![0].meal!.chefId!.sId!,role: "chef",userLocation:
                                LatLng(order.items![0].meal!.chefId!.addresses![0].lat!,
                                    order.items![0].meal!.chefId!.addresses![0].lng !)  ),

                            child: TrackingOrderPage(
                              deliveryMethod: order.deliveryMethod!,
                              orderId:order.sId.toString() ,
                              lat:order.items![0].meal!.chefId!.addresses![0].lat! ,
                              lng: order.items![0].meal!.chefId!.addresses![0].lng !,
                              formatted: formatted,
                              chefName: chefName,
                              chefProfileImage: chefProfileImage,
                              simplifiedItems: simplifiedItems,



                              phoneNumberUser: order.items![0].meal!.chefId!.phoneNumber!,
                              imageUser: order.items![0].meal!.chefId!.profileImage.toString(),
                              userName: chefName,

                              deliveryFullName: " ",
                              phoneNumberDelivery: " ",
                              imageDelivery: " ",
                              StateOrder: order.status!,
                              indexOrder: index,
                            ),
                          ),
                        ),
                      );
                    },
                ),
              ]

          ),
        ],
      ),
    ),
  );
}
