
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/OrderDepositModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/DepositOrderCardInCart.dart';
import 'package:image_picker/image_picker.dart';

Widget buildDepositOrdersList({
  required List<OrderForDepositModel> ordersItem,
  required bool isEdite,
  final GestureTapCallback? onTap,
  context,
}) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.w),
    itemCount: ordersItem.length,
    itemBuilder: (context, index) {
      final order = ordersItem[index];
      return Column(
        children: [
          DepositOrderCard(order: order, isEdite: isEdite),
          SizedBox(height: 16.h),
        ],
      );
    },
  );
}

