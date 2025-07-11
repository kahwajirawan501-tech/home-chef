import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';

Widget chefCardColum({
  required Map<String, dynamic> chef,context,
  required GestureTapCallback onTap

}

){
  var categories = chef["categories"];
  String categoryText = categories != null ? categories.join(" · ") : "No categories available".tr; // إذا كانت null، عرض نص افتراضي

  return  GestureDetector(

    onTap:onTap,
    child: Container(

      padding:  EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,

        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          SizedBox(
            height: 150.h,
            width: double.infinity,

            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(16.r)),


              child: Image(
                image: AssetImage(    chef["image"] != null && chef["image"] != ""
                    ? "assets/images/${chef["image"]}"
                    : "assets/images/Image.png", ),// صورة بديلة),
                fit: BoxFit.cover,

              ),
            ),
          ),//صورة
          SizedBox(height: 8.h),
          Text(chef["name"], style: AppTextStyles.categoriesTextStyle), // استخدام "name" من الـ Map
          Text(categoryText, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories)), // عرض الفئات المتعددة
          SizedBox(height: 4.h),
          Row(
            children: [
              Icon(Icons.star_border_outlined, size: 20.spMin, color: AppColor.primaryColor),
              Text(chef["range"], style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold),), // استخدام "range" من الـ Map

            ],
          ),
          SizedBox(height: 4.h),
        ],
      ),
    ),
  );

}

