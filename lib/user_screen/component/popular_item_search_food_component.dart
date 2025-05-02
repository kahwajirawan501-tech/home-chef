import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/food_details/foodDetailsReady.dart';

Widget popularItemSearchFood(
    {required Map<String, dynamic> food, required BuildContext context,required orientation}) {
  return InkWell(
    onTap: () {
      showModalBottomSheet(
        context: context,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
        ),
        builder: (_) => _orderOptions(context),
      );
    },
    child: Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          margin:  EdgeInsets.only(top: 50.h,),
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
            padding:  EdgeInsets.only(top: 50.0.h, left: 8.w, right: 8.w,bottom: 8.h),
            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  food["name"],
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: AppTextStyles.bodyTextStyle.copyWith(color: AppColor.textColor1),
                ),
                SizedBox(height: 5.h),
                Text(
                  food["nameChef"],
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: AppTextStyles.textFieldStyle.copyWith(color: AppColor.textColor2),
                ),
                SizedBox(height: 5.h),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(food["price"], style: AppTextStyles.bodyTextStyle),
                      CircleAvatar(
                        backgroundColor: AppColor.primaryColor,
                        radius: 14.r,
                        child:  Icon(Icons.add, color: Colors.white, size: 16.spMin),
                      )
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
        Positioned(
          top: 0.h,
          left: 0.w,
          right: 0.w,
          child: Center(
            child: Container(
              width:orientation == Orientation.portrait? 100.w:65.w, //
              height: orientation == Orientation.portrait?100.h:110.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFE0E0E0)

                    ,
                    blurRadius: 6.r,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  food["image"] != null && food["image"] != ""
                      ? "assets/images/${food["image"]}"
                      : "assets/images/Image.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 2.h,

          child: Container(

            padding:  EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.w),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              food["status"] ,
              style: TextStyle(
                color: Colors.white,
                fontSize: 10.spMin,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _orderOptions(BuildContext context) {
  return Container(
    width: double.infinity,
    decoration:  BoxDecoration(
      color: AppColor.boxColors, // لون خلفية القائمة
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30.r),
        topRight: Radius.circular(30.r),
      ),
    ),
    child: Padding(
      padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
      child: Column(

        mainAxisSize: MainAxisSize.min,
        children: [

          Text(
            "Change type of order",
            style:AppTextStyles.categoriesTextStyle.copyWith(fontWeight: FontWeight.bold,fontSize: 18.sp),
          ),
          SizedBox(height: 8.h),

          SizedBox(height:16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              buttonSheet(
                onPressed:() {
                  Navigator.pop(context);

                  navigateTo(context: context,widget: FoodDetailsReady());
                },
                text: "ready",
                height: 40.h,
                width: 100.w,
                // fontSize: AppFontStyles.descriptionSplashScreenFontSize,
                // fontWeight: AppFontStyles.fontWeightBold,
                color: Colors.white,
                colorBackground: AppColor.primaryColor,
                function: (){},
              ),
              buttonSheet(
                onPressed: () {
                  Navigator.pop(context);

                  navigateTo(context: context,widget: FoodDetails());
                },
                text: "preorder",
                height: 40.h,
                width: 100.w,

                color: Colors.white,
                colorBackground: AppColor.primaryColor, function: (){},
              ),
            ],
          ),
        ],
      ),
    ),
  );
}