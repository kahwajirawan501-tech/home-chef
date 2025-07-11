import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/filter/offersModel.dart';
import 'package:home_chef/user_screen/filter/priceModel.dart';
import 'package:home_chef/user_screen/filter/ratingScreen.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int _selectedIndexOffers = -1;
  int _selectedIndexPrice = -1;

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
              Text(
                "Offers".tr,
                style: AppTextStyles.textFieldStyle,
              ),
               SizedBox(height: 20.h),

              SizedBox(
                height: 40.h,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                  itemBuilder: (context, index) =>GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndexOffers = index; // تحديد العنصر عند الضغط عليه
                        });
                      },
                      child: _offersChip(offers[index], context,isSelected: _selectedIndexOffers == index)) ,
                  itemCount: offers.length,
                ),
              ),

               SizedBox(height: 20.h),

              Text(
                "Pricing".tr,
                style: AppTextStyles.textFieldStyle,
              ),
               SizedBox(height: 20.h),
              SizedBox(
                height: 40.h,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                  itemBuilder: (context, index) =>GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndexPrice = index; // تحديد العنصر عند الضغط عليه
                        });
                      },
                      child: _priceChip(price[index],context, isSelected: _selectedIndexPrice == index)) ,
                  itemCount: price.length,
                ),
              ),

               SizedBox(height: 20.h),

              Text(
                "Rating".tr,
                style: AppTextStyles.textFieldStyle,
              ),
               SizedBox(height: 20.h),
              RatingStars(),
               SizedBox(height: 100.h),
        button(onPressed: () {

        }, text: "Filter")
            ],
          ),
        ),
      ),
    );
  }
}
Widget _offersChip(String label,context ,{bool isSelected = false}) {
  return Container(
    margin:  EdgeInsets.only(
      right: Directionality.of(context) == TextDirection.rtl ? 10.0 .w: 0.0.w, // Arabic (RTL)
      left: Directionality.of(context) == TextDirection.ltr ? 10.0.w : 0.0.w,
    ),
    padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(

      color: isSelected ? AppColor.primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(20.r),
border: Border.all(color: HexColor("#D9D9D9")),
        ),
    child: Text(label, style: AppTextStyles.bodyTextStyle.copyWith(color:isSelected?AppColor.backgroundColor: AppColor.textColor1)),
  );}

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
    child: Text(label, style: AppTextStyles.bodyTextStyle.copyWith(color:isSelected?AppColor.backgroundColor: AppColor.textColor1)),
  );}

