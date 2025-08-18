import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/styles/colors.dart';

class RatingStars extends StatefulWidget {
  const RatingStars({
    super.key,
    this.initialValue = 0.0,
    this.onChanged,
    this.readOnly = false,
    this.maxStars = 5,
  });

  /// قيمة مبدئية (0..5). تستخدم double لتوافق الفلاتر، لكن العرض كامل نجوم.
  final double initialValue;

  /// يُستدعى عند تغيّر التقييم (كـ double).
  final ValueChanged<double>? onChanged;

  /// تعطيل التفاعل (مثلاً للعرض فقط).
  final bool readOnly;

  /// عدد النجوم.
  final int maxStars;

  @override
  State<RatingStars> createState() => _RatingStarsState();
}

class _RatingStarsState extends State<RatingStars> {
  late int _rating; // نخزن داخلياً كـ int (0..maxStars)

  @override
  void initState() {
    super.initState();
    _rating = _clamp(widget.initialValue.round());
  }

  @override
  void didUpdateWidget(covariant RatingStars oldWidget) {
    super.didUpdateWidget(oldWidget);
    // لو تغيّرت القيمة الابتدائية من الأب، حدّث الحالة
    if (oldWidget.initialValue != widget.initialValue) {
      _rating = _clamp(widget.initialValue.round());
    }
  }

  int _clamp(int v) => v.clamp(0, widget.maxStars);

  void _handleTap(int index) {
    if (widget.readOnly) return;

    final tapped = index + 1;
    final newRating = (_rating == tapped) ? tapped - 1 : tapped;

    setState(() => _rating = _clamp(newRating));
    widget.onChanged?.call(_rating.toDouble());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.maxStars, (index) {
        final filled = _rating > index;
        return GestureDetector(
          onTap: () => _handleTap(index),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0.w),
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: filled ? AppColor.primaryColor : HexColor("#D9D9D9"),
                  width: 1,
                ),
              ),
              child: Icon(
                Icons.star,
                color: filled ? AppColor.primaryColor : HexColor("#D9D9D9"),
                size: 16.sp,
              ),
            ),
          ),
        );
      }),
    );
  }
}
