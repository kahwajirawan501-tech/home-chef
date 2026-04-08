import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

Widget defaultCheckbox({
  required bool value,
  required ValueChanged<bool?> onChanged,
  required HexColor fillColor,
  required Color activeColor,
  required Color checkColor,
  required BorderSide side,
}) => Container(
  padding: EdgeInsets.only(left: 8),
  width: 45,
  height: 45,
  clipBehavior: Clip.antiAliasWithSaveLayer,
  decoration: ShapeDecoration(shape: CircleBorder(), color: fillColor),
  child: Center(
    child: Checkbox(
      value: value,
      onChanged: onChanged,
      fillColor: MaterialStateProperty.resolveWith<Color?>((
        Set<MaterialState> states,
      ) {
        return fillColor;
      }),
      activeColor: activeColor,
      checkColor: checkColor,
      side: MaterialStateBorderSide.resolveWith((Set<MaterialState> states) {
        if (states.contains(MaterialState.selected)) {
          return side; // عند التحديد
        }
        return BorderSide(color: HexColor("#E8EAED"), width: 1); // بدون تحديد
      }),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    ),
  ),
);
///////////////////////////
Widget customCheckbox({
  required bool value,
  required Function(bool?) onChanged,
  required String label,
}) {
  return Row(
    children: [
      Checkbox(
        fillColor: MaterialStateProperty.resolveWith<Color?>(
              (states) => HexColor("#FDFDFD"),
        ),
        activeColor: Colors.white,
        checkColor: AppColor.primaryColor,
        side: MaterialStateBorderSide.resolveWith((states) {
          return BorderSide(
            color: states.contains(MaterialState.selected)
                ? AppColor.primaryColor
                : HexColor("#E8EAED"),
            width: 1,
          );
        }),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        value: value,
        onChanged: onChanged,
      ),
      Text(
        label,
        style: TextStyle(
          fontSize: 13,
          color: HexColor("#9C9BA6"),
          fontWeight: FontWeight.w400,
        ),
      ),
    ],
  );
}
