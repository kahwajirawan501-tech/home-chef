import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'colors.dart';

class AppTextStyles {

  static TextStyle headingLargeStyle = TextStyle(
    fontSize: 30.sp,
    fontWeight: FontWeight.bold,
    fontFamily: 'Sen',
    color: Colors.white,
  );

  static TextStyle headingMediumStyle = TextStyle(
    fontSize: 24.sp,
    fontFamily: 'Sen',
    fontWeight: FontWeight.bold,
    color: AppColor.textColor1,
  );

  static  TextStyle bodyTextStyle = TextStyle(
    fontSize: 16.sp,
    fontFamily: 'Sen',
    color: AppColor.textColor2,
  );

  static  TextStyle textFieldStyle = TextStyle(
    fontSize: 13.sp,
    fontFamily: 'Sen',
    color:AppColor.textColor1,
  );

  static  TextStyle buttonTextStyle = TextStyle(
    fontSize: 14.sp,
    fontFamily: 'Sen',
    fontWeight: FontWeight.bold,
    color:Colors.white ,
  );

  static  TextStyle appBarTextStyle = TextStyle(
    fontSize: 12.sp,
    fontFamily: 'Sen',
    fontWeight: FontWeight.bold,
    color:AppColor.primaryColor ,
  );
  static  TextStyle categoriesTextStyle = TextStyle(
    fontSize: 20.sp,
    fontFamily: 'Sen',
    color:AppColor.textColor1 ,
  );
  static  TextStyle searchTextStyle = TextStyle(
    fontSize: 17.sp,
    fontFamily: 'Sen',
    color: AppColor.textColorSearch,
  );
  static  TextStyle priceTextStyle = TextStyle(
    fontSize: 28.sp,
    fontFamily: 'Sen',
    color: AppColor.textColorSearch,
  );
  static  TextStyle textButtonTextStyle = TextStyle(
    fontSize: 14,
    fontFamily: 'Sen',
    fontWeight:FontWeight.w400,
    color:AppColor.primaryColor ,
  );
  static  TextStyle titleTextStyle = TextStyle(
    fontSize: 17,
    fontFamily: 'Sen',
    fontWeight:FontWeight.w400,
    color:AppColor.textColor1 ,
  );
}