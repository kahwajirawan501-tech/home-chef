import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/chef/profile/cubit.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import '../../shared/components/constant.dart';
import '../Model/MealModel.dart';
import '../profile/EditMealScreen.dart';
import '../profile/MealDetailsScreen.dart';

Widget popularItemSearchFood({
  required MealModel food,
  required BuildContext context,
  required orientation,
}) {
  return InkWell(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MealDetailsScreen(meal: food),
        ),
      );
    },

    child: Container(
      margin: EdgeInsets.only(top: 16.h),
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
        child:Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // الصورة بعرض ثابت
            SizedBox(
              width: orientation == Orientation.portrait ? 100.w : 65.w,
              height: orientation == Orientation.portrait ? 100.h : 110.h,
              child: ClipOval(
                child: food.photos.isNotEmpty
                    ? Image.network('$api${food.photos.first}', fit: BoxFit.cover)
                    : Image.asset("assets/images/Image.png", fit: BoxFit.cover),
              ),
            ),

            SizedBox(width: 12.w),

            // النصوص تاخد الباقي
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // الاسم مع ellipsis لتجنّب القص
                    Text(
                      food.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.categoriesTextStyle.copyWith(
                        color: AppColor.textColorSearch,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    Text(
                      food.direct ? 'direct' : 'schedule',
                      style: AppTextStyles.bodyTextStyle,
                    ),

                    SizedBox(height: 10.h),

                    // السعر + الأزرار
                    Row(
                      children: [
                        Text('\$${food.price}', style: AppTextStyles.bodyTextStyle),
                        const Spacer(), // يدفع الأزرار لليمين

                        // زر التعديل
                        CircleAvatar(
                          backgroundColor: AppColor.primaryColor,
                          radius: 16.r,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: Icon(Icons.edit, color: Colors.white, size: 16.sp),
                            onPressed: () async {
                              final changed = await Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => EditMealScreen(meal: food)),
                              );
                              if (changed == true) {
                                context.read<HomeChefProfileCubit>().getMealsByCategory(food.categoryId);
                              }

                            },
                          ),
                        ),
                        SizedBox(width: 8.w),

                        // زر الحذف (الأيقونة وسط الدائرة)
                        CircleAvatar(
                          backgroundColor: AppColor.primaryColor,
                          radius: 16.r,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: Icon(Icons.delete_outline_outlined,
                                color: Colors.white, size: 16.sp),
                            onPressed: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (_) => AlertDialog(
                                  title: const Text('تأكيد الحذف'),
                                  content: const Text('هل تريد حذف هذه الوجبة؟'),
                                  actions: [
                                    TextButton(
                                        onPressed: () => Navigator.pop(context, false),
                                        child: const Text('إلغاء')),
                                    TextButton(
                                        onPressed: () => Navigator.pop(context, true),
                                        child: const Text('حذف')),
                                  ],
                                ),
                              );
                              if (confirm == true) {
                                context.read<HomeChefProfileCubit>().deleteMeal(food.id);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        )

      ),
    ),
  );
}
