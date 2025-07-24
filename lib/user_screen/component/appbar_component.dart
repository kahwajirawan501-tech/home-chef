import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

AppBar appbar({
 required orientation,
  required    Widget title,
  required  BuildContext context,
  final Widget? childActionsLeftPortrait,
  final Widget? childActionsRightPortrait,
  final Widget? childActionsLeftLandscape,
  final Widget? childActionsRightLandscape,
  required bool visibleRight,
  final Widget? leadingWidget,
  final PreferredSizeWidget? bottom,
  final Widget? flexibleSpace,
  final Color? color,
  final double? toolbarHeight
})=>AppBar(
  surfaceTintColor:AppColor.backgroundColor,
    backgroundColor: color??AppColor.backgroundColor,
    toolbarHeight:toolbarHeight?? 80.h, // زيادة ارتفاع الشريط
    elevation: 0.0,
     bottom:bottom,
    flexibleSpace: flexibleSpace,
    automaticallyImplyLeading: false,
    leadingWidth:orientation == Orientation.landscape?40.w:55.w ,//orientation == Orientation.landscape?40.w:55.w
    title:  title,
    leading: Padding(
      padding: EdgeInsets.only(
        right: Directionality.of(context) == TextDirection.rtl ? 16.0.w : 0.0.w, // Arabic (RTL)
        left: Directionality.of(context) == TextDirection.ltr ? 16.0 .w: 0.0.w, // English (LTR)
      ),            child: leadingWidget,
    ),
    actions: [
      if (orientation == Orientation.portrait)
//search
        Padding(
          padding: EdgeInsets.only(
            left: Directionality.of(context) == TextDirection.rtl ? 16.0.w : 0.0.w, // Arabic (RTL)
            right: Directionality.of(context) == TextDirection.ltr ? 16.0.w : 0.0.w, // English (LTR)
          ),            child: childActionsLeftPortrait
        ),
 //filter
      if (orientation == Orientation.portrait)
        Visibility(
          visible:visibleRight ,
          child: Padding(
            padding: EdgeInsets.only(
              left: Directionality.of(context) == TextDirection.rtl ? 16.0.w : 0.0.w, // Arabic (RTL)
              right: Directionality.of(context) == TextDirection.ltr ? 16.0.w : 0.0.w, // English (LTR)
            ),            child: childActionsRightPortrait
          ),
        ),

      if (orientation == Orientation.landscape)
        Padding(
          padding: EdgeInsets.only(
            left: Directionality.of(context) == TextDirection.rtl ? 16.0.w : 0.0.w, // Arabic (RTL)
            right: Directionality.of(context) == TextDirection.ltr ? 16.0.w : 0.0.w, // English (LTR)
          ),            child: childActionsLeftLandscape,
        ),
      if (orientation == Orientation.landscape)

        Visibility(
          visible: visibleRight,
          child: Padding(
            padding: EdgeInsets.only(
              left: Directionality.of(context) == TextDirection.rtl ? 16.0.w : 0.0.w, // Arabic (RTL)
              right: Directionality.of(context) == TextDirection.ltr ? 16.0.w : 0.0.w, // English (LTR)
            ),            child: childActionsRightLandscape
          ),
        ),
    ],



);