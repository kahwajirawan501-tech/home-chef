import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/filter/FilterOptions.dart';
import 'package:home_chef/user_screen/filter/priceModel.dart';
import 'package:home_chef/user_screen/filter/ratingScreen.dart';

class FilterScreen extends StatefulWidget {
  final String type;            // "meal" أو "chef"
  final FilterOptions? initial; // اختياري

  const FilterScreen({super.key, required this.type, this.initial});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int _selectedIndexPrice = -1;
  double _selectedRating = 0; // عدّل حسب RatingStars عندك


  @override
  Widget build(BuildContext context) {

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
      backgroundColor: AppColor.backgroundColor,

      child: SingleChildScrollView(

        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 16.0.w,vertical: 16.0.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // زر الإغلاق والعنوان
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text(
                    "Filter your search".tr,
                    style: AppTextStyles.searchTextStyle,
                  ),

                  Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: BoxDecoration(
                      color: HexColor("#ECF0F4"),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: IconButton(
                        icon:  Icon(Icons.close,size:20.spMin ,),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                  ),
                ],
              ),


               SizedBox(height: 20.h),


              // أخفي السعر لو النوع "chef"
              if (widget.type == "meal") ...[
                Text(
                  "Pricing".tr,
                  style: AppTextStyles.textFieldStyle,
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 40.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (_, __) => SizedBox(width: 8.w),
                    itemCount: priceRanges.length,
                    itemBuilder: (context, index) => GestureDetector(
                      onTap: () => setState(() => _selectedIndexPrice = index),
                      child: _priceChip(
                        priceRanges[index].label, // ← بدل price[index]
                        context,
                        isSelected: _selectedIndexPrice == index,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),

              ]
,


              Text(
                "Rating".tr,
                style: AppTextStyles.textFieldStyle,
              ),
               SizedBox(height: 20.h),

              // اربط RatingStars لتُحدّث _selectedRating
              RatingStars(
                // افتراض: ودجتك تدعم onChanged أو value
                // إن لم تدعم، خزن القيمة بالطريقة المناسبة عندك
                onChanged: (v) => setState(() => _selectedRating = v),
                initialValue: _selectedRating,
              ),

              SizedBox(height: 100.h),
              button(
                onPressed: () {
                  int? minP;
                  int? maxP;
                  if (_selectedIndexPrice != -1) {
                    minP = priceRanges[_selectedIndexPrice].min;
                    maxP = priceRanges[_selectedIndexPrice].max;
                  }

                  Navigator.pop(context, FilterOptions(
                    minRating: _selectedRating > 0 ? _selectedRating : null,
                    minPrice: minP,
                    maxPrice: maxP,
                  ));

                },
                text: "Filter".tr,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _priceChip(String label, context,{bool isSelected = false}) {
  return Container(
    margin:  EdgeInsets.only(
      right: Directionality.of(context) == TextDirection.rtl ? 10.0 .w: 0.0.w, // Arabic (RTL)
      left: Directionality.of(context) == TextDirection.ltr ? 10.0.w : 0.0.w,

    ),
    padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(

      color: isSelected ? AppColor.primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(50.r),
      border: Border.all(color: HexColor("#D9D9D9")),

       ),
    child: Text(label, style: AppTextStyles.bodyTextStyle.copyWith(fontSize: 14.spMin,color:isSelected?AppColor.backgroundColor: AppColor.textColor1)),
  );}


