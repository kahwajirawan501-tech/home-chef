import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/Model/chef_by_categories_Model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';

Widget chefCardRow({
  required ChefByCategoriesModel chef,context,
  required GestureTapCallback onTap
}

    ){

  String categoryText = chef.categories != null
      ? chef.categories!.map((e) => e.name ?? "").where((name) => name.isNotEmpty).join(" · ")
      : "No categories available".tr;

  return  GestureDetector(
    onTap:onTap,
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(

           // crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(
                width: 70,
                height: 70,
                child:ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                  child: chef.profileImage != null && chef.profileImage != ""
                      ? Image.network(
                    "$api${chef.profileImage}",
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        "assets/images/Image.png",
                        fit: BoxFit.cover,
                      );
                    },
                  )
                      : Image.asset(
                    "assets/images/Image.png",
                    fit: BoxFit.cover,
                  ),
                )

              ),
              SizedBox(width: 8.w),
              Expanded(

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(chef.fullName.toString(),overflow: TextOverflow.ellipsis,
                        maxLines: 1,  style: AppTextStyles.bodyTextStyle), // استخدام "name" من الـ Map
                    SizedBox(height: 4.h),
                    Text(categoryText,maxLines: 1,overflow: TextOverflow.ellipsis ,style: AppTextStyles.appBarTextStyle.copyWith(color: AppColor.textColorCategories)), // عرض الفئات المتعددة
                    SizedBox(height: 4.h),
                    Row(
                      children: [

                        Icon(Icons.star_border_outlined, size: 14.spMin, color: AppColor.primaryColor),
                        Text(chef.averageRating.toString(),overflow: TextOverflow.ellipsis,
                          maxLines: 1, style: AppTextStyles.textFieldStyle,), // استخدام "range" من الـ Map

                      ],
                    ),

                  ],
                ),
              ),

            ],

          ),
          Padding(
            padding:  EdgeInsets.symmetric(vertical: 8.0.h),
            child: Container(width:double.infinity ,height: 1,color:Colors.grey.shade200,),
          )
        ],
      ),
    ),
  );

}

