import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';

Widget chefCardRow({
  required Map<String, dynamic> chef,context,
  required GestureTapCallback onTap
}

    ){
  var categories = chef["categories"];
  String categoryText = categories != null ? categories.join(" · ") : "No categories available"; // إذا كانت null، عرض نص افتراضي

  return  GestureDetector(
    onTap:onTap,
    child: Container(
      padding:  EdgeInsets.symmetric(horizontal: 8.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80.w,
            height: 80.h,
            child: ClipRRect(
              borderRadius: BorderRadius.all(Radius.circular(16)),


              child: Image(
                image: AssetImage(    chef["image"] != null && chef["image"] != ""
                    ? "assets/images/${chef["image"]}"
                    : "assets/images/Image.png", ),// صورة بديلة),
                fit: BoxFit.cover,

              ),
            ),
          ),
          SizedBox(width: 8.w),

          Expanded(

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(chef["name"],overflow: TextOverflow.ellipsis,
                    maxLines: 1,  style: AppTextStyles.bodyTextStyle), // استخدام "name" من الـ Map
                SizedBox(height: 4.h),
                Text(categoryText, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories)), // عرض الفئات المتعددة
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(Icons.star_border_outlined, size: 20.spMin, color: AppColor.primaryColor),
                    Text(chef["range"],overflow: TextOverflow.ellipsis,
                      maxLines: 1, style: AppTextStyles.bodyTextStyle,), // استخدام "range" من الـ Map

                  ],
                ),
              ],
            ),
          ),

        ],
      ),
    ),
  );

}

