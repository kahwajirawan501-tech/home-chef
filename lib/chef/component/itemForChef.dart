import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import '../Model/MealModel.dart';

Widget popularItemSearchFood({
  required MealModel food,
  required BuildContext context,
  required orientation,
}) {
  return InkWell(
    onTap: () {},
    child: Container(
      margin: EdgeInsets.only(top: 30.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFE0E0E0),
            blurRadius: 8.r,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.only(
          top: 10.0.h,
          left: 8.w,
          right: 8.w,
          bottom: 8.h,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // حاوية تضبط الصورة بالنص عاموديًا
            Center(
              child: Container(
                width: orientation == Orientation.portrait ? 100.w : 65.w,
                height: orientation == Orientation.portrait ? 100.h : 110.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFFE0E0E0),
                      blurRadius: 6.r,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: food.photos.isNotEmpty
                      ? Image.network(
                    'http://192.168.1.104:3000${food.photos.first}', //
                    fit: BoxFit.cover,
                  )
                      : Image.asset(
                    "assets/images/Image.png",
                    fit: BoxFit.cover,
                  ),

                ),
              ),
            ),

            SizedBox(width: 60.w),

            // النصوص
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${food.name} ',
                    style: AppTextStyles.categoriesTextStyle.copyWith(
                      color: AppColor.textColorSearch,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Text(
                        "Direct",
                        style: AppTextStyles.bodyTextStyle,
                      ),
                      SizedBox(width: 16,),
                      Text(
                        " Not Direct",
                        style: AppTextStyles.bodyTextStyle,
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('${food.price} \$' , style: AppTextStyles.bodyTextStyle),
                      SizedBox(width: 60.w,),
                      CircleAvatar(
                        backgroundColor: AppColor.primaryColor,
                        radius: 10.r,
                        child: Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 14.spMin,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
