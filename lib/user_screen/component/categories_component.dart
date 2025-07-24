import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

Widget category({
  required String label,context ,bool isSelected = false,
  final BoxBorder? border
}){
  return Container(
    // margin:  EdgeInsets.only(
    //   right: Directionality.of(context) == TextDirection.rtl ? 2.0.w : 0.0.w, // Arabic (RTL)
    //   left: Directionality.of(context) == TextDirection.ltr ? 2.0 .w: 0.0.w,
    // ),
    padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(

      color: isSelected ? AppColor.primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(20.r),
border: border,
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1), // لون الظل مع الشفافية
          blurRadius: 8.r, // تأثير التوهج (الانتشار) للظل
          offset: Offset(1, 1), // تحريك الظل (محور X و Y)
          spreadRadius:1.r, // توسيع نطاق الظل
        ),
      ],    ),
    child: Center(child: Text(label, style: AppTextStyles.buttonTextStyle.copyWith(color:isSelected? Colors.white:AppColor.textColor1))),
  );
}