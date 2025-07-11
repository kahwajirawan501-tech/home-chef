import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildButton(
{
required String text,
required Color bgColor,
required Color textColor,
 required VoidCallback onPressed})
{
  return SizedBox(
    height: 32.h,
    child: TextButton(

      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,

        side: BorderSide(color: textColor),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: textColor,fontSize: 10.spMin)),
    ),
  );
}
