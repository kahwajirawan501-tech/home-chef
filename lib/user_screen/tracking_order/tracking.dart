import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/cubit.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/states.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

class TrackingOrderPage extends StatefulWidget {
final String orderId;
final double lat;
final double lng;
  const TrackingOrderPage({super.key, required this.orderId, required this.lat, required this.lng});

  @override
  State<TrackingOrderPage> createState() => _TrackingOrderPageState();
}


class _TrackingOrderPageState extends State<TrackingOrderPage>with WidgetsBindingObserver {

  @override
  void initState() {

    super.initState();
    WidgetsBinding.instance.addObserver(this); // ✅
LocationCubit.get(context).getCurrentLocation();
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
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    bool isLeft=Directionality.of(context) == TextDirection.ltr;
   // final Completer<GoogleMapController> _controller = Completer();


    return BlocConsumer<LocationCubit,LocationStates>(
      listener: (context, state) {
        if (state is DeliveryLocationUnavailableState) {
         showToast(text:'موقع الدليفري غير متوفر حالياً.', state: ToastStates.SUCCESS);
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
            // if (state is DeliveryLocationUnavailableState)
            //   Positioned(
            //     top: 10,
            //     left: 10,
            //     right: 10,
            //     child: Container(
            //       padding: EdgeInsets.all(8),
            //       color: Colors.red.withOpacity(0.8),
            //       child: Text(
            //         'موقع الدليفري غير متوفر حالياً.',
            //         style: TextStyle(color: Colors.white),
            //         textAlign: TextAlign.center,
            //       ),
            //     ),
            //   ),

            // السحب للأعلى لعرض التفاصيل
            DraggableScrollableSheet(
              initialChildSize: 0.2, // عند الفتح أول مرة
              minChildSize: 0.2,
              maxChildSize: 0.85, // عند السحب الكامل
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
                  child: SingleChildScrollView(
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
                          SizedBox(height: 20.h),

                          // تفاصيل الطلب الرئيسية
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
                            child: Row(
                              children: [
                                ClipRRect(borderRadius: BorderRadius.circular(16.r),
                                  child: Image.asset("assets/images/cheff.png",fit:BoxFit.cover ,height: 80.h,width: 80.w,),),
                                SizedBox(width: 16.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Uttora Coffee House",
                                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),

                                      SizedBox(height: 4.h),
                                      Text('Orderd at 06 Sept, 10:00pm',style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.normal)),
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
                                crossAxisAlignment: CrossAxisAlignment.start
                                ,
                                children: [
                                  Text(' 2x Burger',
                                      style: AppTextStyles.buttonTextStyle.copyWith(color:AppColor.textColorCategories ,fontWeight: FontWeight.normal)),
                                  Text('4x Sanwitch',
                                      style:AppTextStyles.buttonTextStyle.copyWith(color:AppColor.textColorCategories,fontWeight: FontWeight.normal )),
                                ],
                              ),
                            ],
                          ),

                          SizedBox(height: 20.h),

                          // الزمن المتوقع للتوصيل
                          Center(
                            child: Column(
                              children: [
                                Text(
                                  '20 min',
                                  style:AppTextStyles.headingLargeStyle.copyWith(color: AppColor.textColorSearch),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  'Estimated delivery time',
                                  style:AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),
                                ),
                              ],
                            ),
                          ),


                          Theme(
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

                                      title: Text('Your order has been received',
                                          style: AppTextStyles.textFieldStyle.copyWith(color: AppColor.primaryColor)),
                                      content: SizedBox.shrink(),
                                      isActive: true,
                                      state: StepState.complete,
                                      stepStyle: StepStyle(color: AppColor.primaryColor)

                                  ),
                                  Step(
                                      title: Text('The restaurant is preparing your food', style:
                                      AppTextStyles.textFieldStyle.copyWith(color: AppColor.textColorCategories)),
                                      content: SizedBox.shrink(),
                                      isActive: true,

                                      state: StepState.complete,
                                      stepStyle: StepStyle(color: AppColor.primaryColor,)
                                  ),
                                  Step(
                                    title: Text("Your order has been picked up for delivery", style:
                                    AppTextStyles.textFieldStyle.copyWith(color: AppColor.textColorCategories)),
                                    content: SizedBox.shrink(),
                                    isActive: false,
                                    state: StepState.complete,
                                  ),
                                  Step(
                                    title: Text('Order arriving soon!', style:
                                    AppTextStyles.textFieldStyle.copyWith(color: AppColor.textColorCategories)),
                                    content: SizedBox.shrink(),
                                    isActive: false,
                                    state: StepState.complete,
                                  ),
                                ],

                              ),
                            ),
                          ),


                          SizedBox(height: 5.h),
                          Container(
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r),color: AppColor.boxColors.withOpacity(0.4),),

                            child: Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 16.0.w,vertical: 8.h),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 30.r,
                                    backgroundImage: AssetImage('assets/images/driver.png'), // ضع صورة السائق هنا
                                  ),
                                  SizedBox(width: 5.w,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Robert F.', style: AppTextStyles.searchTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColorSearch)),
                                        Text('Courier', style: TextStyle(color: Colors.grey)),

                                      ],

                                    ),
                                  ),
                                  Spacer(),
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          LocationCubit.get(context).callNumber('123456789'); // ضع الرقم الذي تريده هنا
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(horizontal: 5.w,vertical: 5.h),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(20.r),
                                            color: AppColor.primaryColor,
                                          ),
                                          child: Icon(
                                            Icons.phone,
                                            color: Colors.white,
                                            size: 30.sp,
                                          ),
                                        ),
                                      ),

                                      SizedBox(width: 10.w,),
                                      // GestureDetector(
                                      //
                                      //   child:  Image.asset("assets/images/Chat.png",),
                                      //   onTap: () {
                                      //
                                      //   },
                                      // ),
                                    ],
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
