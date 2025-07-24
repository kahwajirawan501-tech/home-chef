import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

Widget buildMenuSection({required List<Widget> items}) {
  return GestureDetector(

    child: Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      elevation: 0.0,
      color: AppColor.boxColorProfile,
      child: Column(
        children: items,
      ),
    ),
  );
}
Widget buildMenuItem(
    {required String image,required  String title,
      required VoidCallback onTap,required String subtitle,required bool isSubtitle,required isTrailing }) {
  return ListTile(
    leading: Image(image:AssetImage(image)),
    title: Text(title, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColor1)),
    subtitle:isSubtitle? Text(subtitle, style: AppTextStyles.buttonTextStyle.copyWith(color:
    AppColor.textColorProfile,fontWeight: FontWeight.normal)):null,
    trailing:isTrailing?Icon(Icons.arrow_forward_ios, size: 16.sp):null,


    onTap: onTap,
  );
}