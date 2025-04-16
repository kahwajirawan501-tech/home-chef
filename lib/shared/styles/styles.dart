import 'package:flutter/material.dart';

import 'colors.dart';

class AppTextStyles {

  static TextStyle headingLargeStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.bold,
    fontFamily: 'Sen',
    color: Colors.white,
  );

  static TextStyle headingMediumStyle = TextStyle(
    fontSize: 24,
    fontFamily: 'Sen',
    fontWeight: FontWeight.bold,
    color: AppColor.textColor1,
  );

  static  TextStyle bodyTextStyle = TextStyle(
    fontSize: 16,
    fontFamily: 'Sen',
    color: AppColor.textColor2,
  );

  static  TextStyle textFieldStyle = TextStyle(
    fontSize: 13,
    fontFamily: 'Sen',
    color:AppColor.textColor1,
  );

  static  TextStyle buttonTextStyle = TextStyle(
    fontSize: 14,
    fontFamily: 'Sen',
    fontWeight: FontWeight.bold,
    color:Colors.white ,
  );


}