import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/styles/colors.dart';

class RatingStars extends StatefulWidget {
  const RatingStars({super.key});

  @override
  State<RatingStars> createState() => _RatingStarsState();
}

class _RatingStarsState extends State<RatingStars> {
  int _rating = 0; // القيمة المختارة من النجوم

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // توسيط النجوم
      children: List.generate(5, (index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              if (_rating == index + 1) {
                _rating = _rating - 1; // أنقص نجمة واحدة فقط
              } else {
                _rating = index + 1; // إذا ضغط على نجمة أخرى، نحدث التقييم عادي
              }
            });
          },
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 8.0.w),
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _rating > index ? AppColor.primaryColor  : HexColor("#D9D9D9"),

                  width: 1,
                ),
              ),
              child: Icon(
                Icons.star,
                color: _rating > index ? AppColor.primaryColor : HexColor("#D9D9D9"),
                size: 16.sp,
              ),
            ),
          ),
        );
      }),
    );
  }
}
