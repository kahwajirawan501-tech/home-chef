import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/Model/CartMealModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

Widget buildOrdersList({
  required List<CartMealModel> ordersItem,
  required bool isEdite,
  final GestureTapCallback? onTap

}) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.w),
    itemCount: ordersItem.length,
    itemBuilder: (context, index) {
      final order = ordersItem[index];
      return Column(
        children: [
          _buildOrderCard(order,isEdite,onTap),
          SizedBox(height: 16.h),
        ],
      );
    },
  );
}

Widget _buildOrderCard(CartMealModel order,isEdite,onTap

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
            ClipRRect(
              borderRadius: BorderRadius.circular(16.r),
              child:
            order.photos!.isNotEmpty&&  order.photos![0].isNotEmpty ?
                Image.network("$api${order.photos![0]}",fit:BoxFit.cover ,height: 120.h,width: 110.w, errorBuilder: (context, error, stackTrace) {
    return Image.asset(
    "assets/images/Image.png",
    width: 80,
    height: 80,
    fit: BoxFit.cover,
  );
},):
              Image.asset("assets/images/Image.png",fit:BoxFit.cover ,height: 120.h,width: 110.w,),

            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Row(
                    children: [
                      Text(order.name.toString(), style: AppTextStyles.searchTextStyle.
                      copyWith(color: AppColor.backgroundColor)),
                      Spacer(),
                      Visibility(
                        visible: isEdite,
                          child: GestureDetector(
                            onTap: onTap,
                              child: Icon(Icons.close,color: AppColor.primaryColor,))),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(order.totalPrice.toString(),style: AppTextStyles.searchTextStyle.copyWith
                    (color: AppColor.backgroundColor,fontWeight: FontWeight.bold)),
                  Row(

                    children: [
                      Spacer(),
                      Counter(
                          color: AppColor.backgroundColorBlack,
                          text: order.quantity.toString(),
                          onTapMin:() {

                          } ,onTapAdd: () {

                          },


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