import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/addressModel.dart';
import 'package:home_chef/shared/styles/styles.dart';

import '../../shared/styles/colors.dart' show AppColor;

Widget dropdownAddress({
  required List<AddressModel> items,
  required ValueChanged<AddressModel?> onChanged,
  required AddressModel? selectedValue,
}) => Container(
  clipBehavior: Clip.antiAliasWithSaveLayer,
  decoration: BoxDecoration(
    color: AppColor.boxColors,
    borderRadius: BorderRadius.circular(12.r),
  ),
  child: Padding(
    padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
    child: Row(
      children: [
        Icon(Icons.place, size: 25.spMin,color: AppColor.primaryColor,),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: DropdownButton<AddressModel>(
            hint: Text(
              "Select Address".tr,
              style: AppTextStyles.buttonTextStyle.copyWith(
                color: AppColor.hintColor3,
                fontWeight: FontWeight.normal,
                overflow: TextOverflow.fade,
              ),
            ),
            icon: Icon(Icons.arrow_drop_down_outlined),
            value: selectedValue,
            iconSize: 20.sp,
            dropdownColor: AppColor.boxColors,
            borderRadius: BorderRadius.circular(12.r),
            underline: SizedBox(),
            items: items.map((item) {
              return DropdownMenuItem<AddressModel>(
                value: item,
                child: Text(
                  item.labelAs.toString(),
                  style: TextStyle(
                    color: HexColor("6C6D72"),
                    fontSize: 14,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    ),
  ),
);
