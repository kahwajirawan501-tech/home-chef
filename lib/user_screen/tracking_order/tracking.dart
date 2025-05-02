import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:url_launcher/url_launcher.dart';

class TrackingOrderPage extends StatefulWidget {


  @override
  State<TrackingOrderPage> createState() => _TrackingOrderPageState();
}
void _callNumber(String phoneNumber) async {
  final Uri url = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}

class _TrackingOrderPageState extends State<TrackingOrderPage> {
  @override
  Widget build(BuildContext context) {
    bool isLeft=Directionality.of(context) == TextDirection.ltr;

    return Scaffold(

      backgroundColor: HexColor("#D8E3ED"),
      body: Stack(
        children: [
          // الخريطة ومسار الطلب
          Container(
            color: HexColor("#D8E3ED"),
            child: Center(
              child: Icon(Icons.map, size: 150.sp, color:AppColor.primaryColor),
            ),
          ),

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
                                         _callNumber('123456789'); // ضع الرقم الذي تريده هنا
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
                                     GestureDetector(

                                       child:  Image.asset("assets/images/Chat.png",),
                                       onTap: () {

                                       },
                                     ),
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
    );
  }
}
