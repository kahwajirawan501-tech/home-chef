import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

Widget dropdownComponent({
 required  List<String> items,
  required ValueChanged onChanged,
  required String? selectedValue,
})=>  Container(
  clipBehavior: Clip.antiAliasWithSaveLayer,

  decoration: BoxDecoration(
    color: AppColor.boxColors,
    borderRadius: BorderRadius.circular(12.r),
  ),
  child: Padding(
    padding:  EdgeInsets.symmetric(vertical: 10.h,horizontal: 10.w),
    child: Row(
      children: [
        Icon(
          Icons.people_outline,
size: 25.spMin,
        ),
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 16.w),
          child: DropdownButton<String>(
            hint: Text("gender".tr,style: AppTextStyles.buttonTextStyle.copyWith(
                color: AppColor.hintColor3,
                fontWeight: FontWeight.normal,
                overflow: TextOverflow.fade
            ),),
            icon: Icon(Icons.arrow_drop_down_outlined, ),
            value: selectedValue,
            iconSize: 20.sp,
            dropdownColor: AppColor.boxColors,
            borderRadius: BorderRadius.circular(12.r),
            underline: SizedBox(),
            items: items
                .map((item) => DropdownMenuItem<String>(

              child: Text(item,
                  style: TextStyle(
                      color: HexColor("6C6D72"),
                      fontSize: 14)),
              value: item
              ,

            ))
                .toList(), onChanged: onChanged,
            // onChanged: (item) =>
            //     UserRegisterCubit.get(context)
            //         .changeDropDownGender(item),
            // value: UserRegisterCubit.get(context)
            //     .selectedItemGender,
          ),
        ),
      ],
    ),
  ),
);