import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/constant.dart';

Widget rowImageAndText({
  final double? radius,
  required String image,
  required String title,
  required String subTitle

})=>  Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  mainAxisAlignment: MainAxisAlignment.start,
  children: [
    CircleAvatar(
      radius:radius?? 40.r,
      backgroundImage: imageProfile!=null?NetworkImage(api+imageProfile!):AssetImage(imageCopy), // صورتك هنا
    ),
    SizedBox(width: 16.w),
    Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10.h),

          Text(
            title,
            style: TextStyle(fontSize: 18.spMin, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5.h),
          Text(
            subTitle,
            style: TextStyle(fontSize: 14.spMin, color: Colors.grey),
          ),
        ],
      ),
    ),
  ],
);