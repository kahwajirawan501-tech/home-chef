
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/cubit.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/states.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../shared/components/constant.dart' show api, imageCopy;

class TrackingOrderPage extends StatefulWidget {
final String orderId;
final double lat;
final double lng;
//
  final  String formatted;
  final String? chefName;
  final String? chefProfileImage;
  final simplifiedItems;

  final String phoneNumberUser;//for delivery tracking user or chef
  final String ?imageUser;//for delivery tracking user or chef
  final String ?userName;//for delivery tracking user or chef

  final String phoneNumberDelivery;//tracing for delivery
  final String? deliveryFullName;//tracing for delivery
  final String ?imageDelivery;//tracing for delivery

  final String StateOrder;
  final int indexOrder;
 final String deliveryMethod;
  const TrackingOrderPage({super.key, required this.orderId, required this.lat, required this.lng, required this.formatted, this.chefName, this.chefProfileImage, this.deliveryFullName, this.simplifiedItems, required this.phoneNumberUser, required this.imageDelivery, required this.imageUser,required this.userName, required this.phoneNumberDelivery, required this.StateOrder, required this.indexOrder, required this.deliveryMethod});

  @override
  State<TrackingOrderPage> createState() => _TrackingOrderPageState();
}


class _TrackingOrderPageState extends State<TrackingOrderPage>with WidgetsBindingObserver {
  Timer? _timer;
  late String currentOrderStatus;

  @override
  void initState() {

    super.initState();
    WidgetsBinding.instance.addObserver(this); // ✅
    currentOrderStatus = widget.StateOrder;

//LocationCubit.get(context).getCurrentLocation();
    _timer = Timer.periodic(Duration(seconds: 10), (_) {
      DrawerCubit.get(context).getOrderGoing();
    });
    }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      // عند العودة من الإعدادات، نحاول مجددًا
    }
  }
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    bool isLeft=Directionality.of(context) == TextDirection.ltr;


    return BlocConsumer<LocationCubit,LocationStates>(
      listener: (context, state) {
        if (state is DeliveryLocationUnavailableState) {
         showToast(text:"The delivery site is currently unavailable.".tr, state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) => Scaffold(

        backgroundColor: HexColor("#D8E3ED"),
        body:
          Stack(
          children: [
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LocationCubit.get(context).userLocation,  // موقع المستخدم الثابت (مثلاً مكان التوصيل)
                zoom: 14,  // مستوى تقريب متوسط
              ),
              markers: LocationCubit.get(context).markers,
              polylines: LocationCubit.get(context).polylines,
              onMapCreated: (controller) {
                LocationCubit.get(context).mapController = controller;
              },
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
            ),
            DraggableScrollableSheet(
              initialChildSize: 0.2, // عند الفتح أول مرة
              minChildSize: 0.2,
              maxChildSize: (CacheHelper.getData(key: "role")=="user"&&widget.deliveryMethod=="with_delivery")? 0.85:0.4, // عند السحب الكامل
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10.r,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                  child: BlocConsumer<DrawerCubit,DrawerStates>(

                    listener: (context, state) {
                      if (state is GetOrderGoingSucssessfullStateStates) {
                        final order = DrawerCubit.get(context).orderGoing[widget.indexOrder];

                        setState(() {
                          currentOrderStatus = order.status!; // ✅ هنا يتم التحديث
                        });
                      }
                    },
                    builder: (context, state) => SingleChildScrollView(
                      controller: scrollController,
                      child: Padding(
                        padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                width: 50.w,
                                height: 5.h,
                                decoration: BoxDecoration(
                                  color: HexColor("#D8E3ED"),

                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                              ),
                            ),
                            Visibility(
                                visible: CacheHelper.getData(key: "role")=="user",
                                child: SizedBox(height: 20.h)),

                            // تفاصيل الطلب الرئيسية
                            Visibility(
                              visible: CacheHelper.getData(key: "role")=="user",
                              child: Column(
                                children: [
                                  Padding(
                                    padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
                                    child: Row(
                                      children: [
                                        ClipRRect(borderRadius: BorderRadius.circular(16.r),
                                          child:widget.chefProfileImage==null ?Image.asset(imageCopy,fit:BoxFit.cover ,height: 80.h,width: 80.w,):Image.network(api+widget.chefProfileImage!,fit:BoxFit.cover ,height: 80.h,width: 80.w,),),
                                        SizedBox(width: 16.w),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(widget.chefName ?? "Unknown Chef".tr,
                                                  style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),

                                              SizedBox(height: 4.h),
                                              Text("Order at ".tr+widget.formatted,style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.normal)),
                                            ],
                                          ),
                                        ),

                                      ],
                                    ),
                                  ),
                                  // عناصر الطلب
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: widget.simplifiedItems?.map<Widget>((item) {
                                          return Text(
                                            '${item['quantity']}x ${item['name']}',
                                            style: AppTextStyles.buttonTextStyle.copyWith(
                                              color: AppColor.textColorCategories,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          );
                                        }).toList() ?? [],
                                      )

                                    ],
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 5.h),

                            Visibility(
                              visible:( CacheHelper.getData(key: "role")=="user"&&widget.deliveryMethod=="with_delivery"),
                              child: Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: ColorScheme.light(
                                    primary: AppColor.primaryColor, // لون الخط والدائرة الفعّالة
                                  ),
                                ),
                                child: Padding(

                                  padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
                                  child: Stepper(

                                    physics: NeverScrollableScrollPhysics(),
                                    currentStep:1 ,

                                    controlsBuilder: (context, details) => Container(), // إخفاء الأزرار
                                    steps: [

                                      Step(
                                          title: Text("The chef has accepted your request.".tr,
                                              style: AppTextStyles.textFieldStyle.copyWith(color: AppColor.primaryColor)),
                                          content: SizedBox.shrink(),
                                          isActive: true,
                                          state: StepState.complete,
                                          stepStyle: StepStyle(color: AppColor.primaryColor)

                                      ),
                                      Step(
                                          title: Text("The chef is preparing your food.".tr, style:
                                          AppTextStyles.textFieldStyle.copyWith(color: AppColor.primaryColor)),
                                          content: SizedBox.shrink(),
                                          isActive: true,
                                          state: StepState.complete,
                                          stepStyle: StepStyle(color: AppColor.primaryColor,)
                                      ),

                                      //assignedToDelivery
                                      Step(
                                          title: Text("One of the delivery drivers agreed to the order.".tr, style:
                                          AppTextStyles.textFieldStyle.copyWith(color: (
                                              currentOrderStatus=="assignedToDelivery"||currentOrderStatus=="pickedUp")?  AppColor.primaryColor:AppColor.textColorCategories)),
                                          content: SizedBox.shrink(),
                                          isActive:(currentOrderStatus=="assignedToDelivery"||currentOrderStatus=="pickedUp")? true:false,

                                          state: StepState.complete,
                                          stepStyle: StepStyle(color: (currentOrderStatus=="assignedToDelivery"||currentOrderStatus=="pickedUp")? AppColor.primaryColor:AppColor.textColorCategories,)
                                      ),
                                      //pickedUp
                                      Step(
                                          title: Text("Your order has been picked up for delivery.".tr, style:
                                          AppTextStyles.textFieldStyle.copyWith(color:currentOrderStatus=="pickedUp"?AppColor.primaryColor :AppColor.textColorCategories)),
                                          content: SizedBox.shrink(),
                                          isActive:currentOrderStatus=="pickedUp"? true:false,
                                          state: StepState.complete,
                                          stepStyle: StepStyle(color: currentOrderStatus=="pickedUp"? AppColor.primaryColor:AppColor.textColorCategories,)

                                      ),
                                      //delivered
                                      Step(
                                          title: Text("Order arriving soon!".tr, style:
                                          AppTextStyles.textFieldStyle.copyWith(color:widget.StateOrder=="delivered"?AppColor.primaryColor: AppColor.textColorCategories)),
                                          content: SizedBox.shrink(),
                                          isActive: widget.StateOrder=="delivered"? true:false,
                                          state: StepState.complete,
                                          stepStyle: StepStyle(color: widget.StateOrder=="delivered"? AppColor.primaryColor:AppColor.textColorCategories,)

                                      ),
                                    ],

                                  ),
                                ),
                              ),
                            ),


                            SizedBox(height: 32.h),
                            Visibility(
                              visible: ( CacheHelper.getData(key: "role")=="user"&&widget.deliveryMethod=="with_delivery")&&
                                  (currentOrderStatus=="assignedToDelivery"||currentOrderStatus=="pickedUp"||currentOrderStatus=="delivered"),
                              child: Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color:AppColor.boxColors,
                                  borderRadius: BorderRadius.circular(16.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8.r,
                                      offset: Offset(0, 3),
                                    )
                                  ],
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 30.r,
                                      backgroundImage: AssetImage('assets/images/driver.png'), // ضع صورة السائق هنا
                                    ),
                                    SizedBox(width: 12.w,),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.deliveryFullName ?? 'Unknown delivery',
                                            style: AppTextStyles.searchTextStyle.copyWith(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                              color: AppColor.textColorSearch,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            "Number for communication ", // أو أي وصف توضيحي آخر
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 13.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(width: 8.w),

                                    GestureDetector(
                                      onTap: () {
                                        LocationCubit.get(context).callNumber(widget.phoneNumberDelivery);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          color: AppColor.primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.phone,
                                          color: Colors.white,
                                          size: 20.sp,
                                        ),
                                      ),
                                    ),

                                  ],
                                ),
                              ),
                            ),

                            Visibility(
                              visible: CacheHelper.getData(key: "role")=="delivery",
                              child: Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color:AppColor.boxColors,
                                  borderRadius: BorderRadius.circular(16.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8.r,
                                      offset: Offset(0, 3),
                                    )
                                  ],
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 30.r,
                                      backgroundImage: widget.imageUser!=null?NetworkImage(api+widget.imageUser!) :AssetImage(imageCopy), // صورتك هنا
                                    ),
                                    SizedBox(width: 12.w,),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.userName ?? 'Unknown delivery',
                                            style: AppTextStyles.searchTextStyle.copyWith(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                              color: AppColor.textColorSearch,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            "Number for communication ", // أو أي وصف توضيحي آخر
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 13.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(width: 8.w),

                                    GestureDetector(
                                      onTap: () {
                                        LocationCubit.get(context).callNumber(widget.phoneNumberUser);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          color: AppColor.primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.phone,
                                          color: Colors.white,
                                          size: 20.sp,
                                        ),
                                      ),
                                    ),
                                    // Row(
                                    //   crossAxisAlignment: CrossAxisAlignment.start,
                                    //   children: [
                                    //     Text(widget.userName ?? 'Unknown delivery', style: AppTextStyles.searchTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColorSearch)),
                                    //     // Text('Courier', style: TextStyle(color: Colors.grey)),
                                    //
                                    //   ],
                                    //
                                    // ),
                                    // Spacer(),
                                    // Row(
                                    //   children: [
                                    //     GestureDetector(
                                    //       onTap: () {
                                    //         LocationCubit.get(context).callNumber(widget.phoneNumberUser); // ضع الرقم الذي تريده هنا
                                    //       },
                                    //       child: Container(
                                    //         padding: EdgeInsets.symmetric(horizontal: 5.w,vertical: 5.h),
                                    //         decoration: BoxDecoration(
                                    //           borderRadius: BorderRadius.circular(20.r),
                                    //           color: AppColor.primaryColor,
                                    //         ),
                                    //         child: Icon(
                                    //           Icons.phone,
                                    //           color: Colors.white,
                                    //           size: 20.sp,
                                    //         ),
                                    //       ),
                                    //     ),
                                    //
                                    //     SizedBox(width: 10.w,),
                                    //     // GestureDetector(
                                    //     //
                                    //     //   child:  Image.asset("assets/images/Chat.png",),
                                    //     //   onTap: () {
                                    //     //
                                    //     //   },
                                    //     // ),
                                    //   ],
                                    // ),
                                  ],
                                ),
                              ),
                            ),

                            Visibility(
                              visible: CacheHelper.getData(key: "role")=="user"&&widget.deliveryMethod=="without_delivery",
                              child: Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color:AppColor.boxColors,
                                  borderRadius: BorderRadius.circular(16.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8.r,
                                      offset: Offset(0, 3),
                                    )
                                  ],
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 30.r,
                                      backgroundImage: widget.imageUser != null
                                          ? NetworkImage(api + widget.imageUser!)
                                          : AssetImage(imageCopy) as ImageProvider,
                                    ),
                                    SizedBox(width: 12.w),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            widget.userName ?? 'Unknown delivery',
                                            style: AppTextStyles.searchTextStyle.copyWith(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                              color: AppColor.textColorSearch,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            "Number for communication ", // أو أي وصف توضيحي آخر
                                            style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 13.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    SizedBox(width: 8.w),

                                    GestureDetector(
                                      onTap: () {
                                        LocationCubit.get(context).callNumber(widget.phoneNumberUser);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          color: AppColor.primaryColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.phone,
                                          color: Colors.white,
                                          size: 20.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            ),
                            // بيانات السائق

                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),

            // زر الرجوع
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 50.h),
              child: Align(
                alignment: isLeft?Alignment.topLeft:Alignment.topRight,
                // Arabic (RTL)
                child: Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                  Navigator.pop(context);
                },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white,height: 40.h,width: 40.w
                  ,):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                  Navigator.pop(context);
                },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white,height: 40.h,width: 40.w):Text(""),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
