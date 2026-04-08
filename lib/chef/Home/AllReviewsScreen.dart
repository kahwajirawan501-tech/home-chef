import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

import '../../shared/components/constant.dart';
import '../Model/reviewModel.dart';

class AllReviewsScreen extends StatelessWidget {
  final List<Review> reviews;

  const AllReviewsScreen({Key? key, required this.reviews}) : super(key: key);


  String buildImageUrl(String? path) {
    if (path == null || path.isEmpty) return '';
    if (path.startsWith('http')) return path;
    return '$api$path';
  }

  String formatDate(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Widget buildStars(int rating, {double size = 18}) {
    final r = rating.clamp(0, 5);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < r ? Icons.star : Icons.star_border,
          size: size.sp,
          color: AppColor.primaryColor,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        backgroundColor: Colors.white,
        title: Text('All Reviews (${reviews.length})'),
      ),
      body: reviews.isEmpty
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.reviews_outlined, size: 64.sp, color: Colors.grey),
            SizedBox(height: 10.h),
            const Text("No reviews yet", style: TextStyle(color: Colors.grey)),
          ],
        ),
      )
          : ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        itemCount: reviews.length,
        separatorBuilder: (_, __) => SizedBox(height: 10.h),
        itemBuilder: (context, index) {
          final r = reviews[index];

          final photo = (r.mealPhotos.isNotEmpty)
              ? buildImageUrl(r.mealPhotos.first)
              : '';

          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.r),
            ),
            padding: EdgeInsets.all(12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة الوجبة
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: photo.isNotEmpty
                      ? Image.network(
                    photo,
                    width: 72.w,
                    height: 72.w,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 72.w,
                      height: 72.w,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.broken_image),
                    ),
                  )
                      : Container(
                    width: 72.w,
                    height: 72.w,
                    color: Colors.grey.shade200,
                    child: const Icon(Icons.image_not_supported),
                  ),
                ),
                SizedBox(width: 12.w),

                // نصوص: اسم الوجبة + نجوم + كومنت + تاريخ
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // سطر أعلى: اسم الوجبة + التاريخ
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              r.mealName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodyTextStyle.copyWith(
                                fontWeight: FontWeight.w700,
                                color: HexColor("#32343E"),
                                fontSize: 16.sp,
                              ),
                            ),
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            formatDate(r.createdAt),
                            style: AppTextStyles.textFieldStyle.copyWith(
                              color: Colors.grey,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6.h),

                      // التقييم نجوم + قيمة رقمية
                      Row(
                        children: [
                          buildStars(r.rating, size: 18),
                          SizedBox(width: 6.w),
                          Text(
                            r.rating.toString(),
                            style: AppTextStyles.textFieldStyle.copyWith(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),

                      // الكومنت
                      if (r.comment.trim().isNotEmpty)
                        Text(
                          r.comment,
                          style: AppTextStyles.textFieldStyle.copyWith(
                            color: HexColor("#32343E"),
                            fontSize: 14.sp,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
