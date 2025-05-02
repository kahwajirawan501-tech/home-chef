import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/cartModels.dart';

Widget buildOrdersList({
  required List<CartModel> ordersItem,

}) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.w),
    itemCount: ordersItem.length,
    itemBuilder: (context, index) {
      final order = ordersItem[index];
      return Column(
        children: [
          _buildOrderCard(order),
          SizedBox(height: 16.h),
        ],
      );
    },
  );
}

Widget _buildOrderCard(CartModel order,

    ) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    elevation: 0.0,
    color: AppColor.backgroundColorBlack,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(borderRadius: BorderRadius.circular(16.r),
              child: Image.asset("assets/images/Image.png",fit:BoxFit.cover ,height: 120.h,width: 110.w,),),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(order.title, style: AppTextStyles.searchTextStyle.copyWith(color: AppColor.backgroundColor)),
                  SizedBox(height: 4.h),
                  Text(order.price,style: AppTextStyles.searchTextStyle.copyWith
                    (color: AppColor.backgroundColor,fontWeight: FontWeight.bold)),
                  Row(

                    children: [
                      Spacer(),
                      Counter(
                          color: AppColor.backgroundColorBlack,
                          text: order.items
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),

      ],
    ),
  );
}