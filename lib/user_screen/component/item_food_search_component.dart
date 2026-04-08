import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/Model/meals_by_categories_Model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';

Widget popularItemSearchFood(
    {required MealsByCategoriesModel food,

      required BuildContext context,required orientation,required chefName,required chefAverageRating,
      required fromScreen}) {
  return InkWell(
    onTap: () {
      navigateTo(context: context,widget: FoodDetails(

        chefName:food.chefId!.fullName,
        idMeals: food.sId,
        price: food.price,
        delivery:food.delivery ,
        details:food.details ,
        direct: food.direct,
        ingredients:food.ingredients ,
        name: food.name,
        notdirect: food.notdirect,
        photos:food.photos,
        pickUp: food.pickUp,
        fromScreen: fromScreen,
          depositThreshold:food.chefId!.depositThreshold!,
          depositPercentage:food.chefId!.depositPercentage!,
        averageRating: food.averageRating!,
        chefAverageRating: chefAverageRating,

      ));

    },
    child: Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.topLeft,
        children: [
          Visibility(
            visible: food.direct!,
            child: Container(

              padding:  EdgeInsets.symmetric(horizontal: 8.h, vertical: 4.w),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "get it now".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 8.spMin,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(top: 10.0.h,bottom: 4.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
            child: food.photos != null && food.photos!.isNotEmpty
                ? Image.network(
              "$api${food.photos![0]}",
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  "assets/images/Image.png",
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                );
              },
            )
                : Image.asset(
              "assets/images/Image.png",
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),

                SizedBox(width: 8.w),

                Expanded(

                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(

                        children: [
                          Expanded(
                            child: Text(food.name.toString(),overflow: TextOverflow.ellipsis,
                                maxLines: 2,  style: AppTextStyles.bodyTextStyle),
                          ),

                        ],
                      ),
                      SizedBox(height: 4.h),
                      // استخدام "name" من الـ Map
                      Text(food.ingredients.toString(),maxLines: 2,overflow: TextOverflow.ellipsis ,style: AppTextStyles.appBarTextStyle.copyWith(color: AppColor.textColorCategories)), // عرض الفئات المتعددة

                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(Icons.star_border_outlined, size: 15.spMin, color: AppColor.primaryColor),
                          Text(food.averageRating.toString()??" ",overflow: TextOverflow.ellipsis,
                            maxLines: 1, style:AppTextStyles.appBarTextStyle.copyWith
                              (color: AppColor.textColorCategories),),
                          SizedBox(width: 4.w,),
                          Text("|",overflow: TextOverflow.ellipsis,
                            maxLines: 1, style:AppTextStyles.appBarTextStyle.copyWith
                              (color: AppColor.textColorCategories),),
                          SizedBox(width: 4.w,),
                          Icon(Icons.price_change_outlined, size: 15.spMin, color: AppColor.primaryColor),
                          Text(food.price.toString(),maxLines: 2,overflow: TextOverflow.ellipsis ,style: AppTextStyles.appBarTextStyle.copyWith(color: AppColor.textColorCategories)), // عرض الفئات المتعددة
                        ],
                      ),


                      Row(
                        children: [


                          Spacer(),

                          CircleAvatar(
                            backgroundColor: AppColor.primaryColor,
                            radius: 14.r,
                            child:  Icon(Icons.add, color: Colors.white, size: 16.spMin),
                          ),
                        ],
                      )
                    ],
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    )
  );
}

