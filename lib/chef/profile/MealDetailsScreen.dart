import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import '../../shared/components/constant.dart'; // فيه api
import '../Model/MealModel.dart';

class MealDetailsScreen extends StatelessWidget {
  final MealModel meal;
  const MealDetailsScreen({super.key, required this.meal});

  String buildImageUrl(String base, String path) {
    final b = base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final p = path.startsWith('/') ? path.substring(1) : path;
    return '$b/$p';
  }

  @override
  Widget build(BuildContext context) {
    final photos = meal.photos;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(meal.name, style: AppTextStyles.titleTextStyle),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صور
            AspectRatio(
              aspectRatio: 16 / 9,
              child: photos.isNotEmpty
                  ? PageView.builder(
                itemCount: photos.length,
                itemBuilder: (_, i) {
                  final url = buildImageUrl(api, photos[i]);
                  // cache-bust خفيف لو الصور تُستبدل على نفس المسار
                  final bust = '?v=${meal.updatedAt.millisecondsSinceEpoch}';
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: Image.network(
                      '$url$bust',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Image.asset(
                        "assets/images/Image.png",
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              )
                  : ClipRRect(
                borderRadius: BorderRadius.circular(16.r),
                child: Image.asset("assets/images/Image.png", fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 16.h),

            // الاسم والسعر
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    meal.name,
                    style: AppTextStyles.categoriesTextStyle.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColor.textColorSearch,
                      fontSize: 18.sp,
                    ),
                  ),
                ),
                Text(
                  '\$${meal.price}',
                  style: AppTextStyles.titleTextStyle.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),

            // بادجات الحالة
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                _chip(meal.direct ? 'Direct' : 'Schedule'),
                if (meal.delivery) _chip('Delivery'),
                if (meal.pickUp) _chip('Pick Up'),
              ],
            ),

            SizedBox(height: 16.h),
            Divider(color: Colors.grey.shade200),

            // Ingredients
            SizedBox(height: 12.h),
            Text('Ingredients', style: AppTextStyles.textFieldStyle),
            SizedBox(height: 6.h),
            Text(
              meal.ingredients.isNotEmpty ? meal.ingredients : '—',
              style: AppTextStyles.bodyTextStyle,
            ),

            SizedBox(height: 16.h),
            // Details
            Text('Details', style: AppTextStyles.textFieldStyle),
            SizedBox(height: 6.h),
            Text(
              meal.details.isNotEmpty ? meal.details : '—',
              style: AppTextStyles.bodyTextStyle,
            ),

            SizedBox(height: 24.h),
            // وقت تحتاج أزرار (تعديل/حذف) ممكن تحطها هون
            // Row(
            //   children: [
            //     Expanded(child: _primaryBtn('Edit', onTap: () {})),
            //     SizedBox(width: 12.w),
            //     Expanded(child: _outlineBtn('Delete', onTap: () {})),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColor.primaryColor.withOpacity(0.08),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.25)),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        text,
        style: AppTextStyles.bodyTextStyle.copyWith(
          color: AppColor.primaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
