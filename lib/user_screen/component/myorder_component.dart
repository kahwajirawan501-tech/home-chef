
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/build_button_component.dart';
import 'package:home_chef/user_screen/my_orders/orderModel.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';

Widget buildMYOrdersList(List<OrderModel> orders,context, {required bool isOngoing}) {
  return ListView.builder(
    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
    itemCount: orders.length,
    itemBuilder: (context, index) {
      final order = orders[index];
      return Column(
        children: [
          buildMyOrderCard(order,context ,isOngoing: isOngoing),
          SizedBox(height: 16.h),
        ],
      );
    },
  );
}

Widget buildMyOrderCard(OrderModel order,context, {required bool isOngoing}) {
  Color? statusColor;
  if (order.status == 'Completed') {
    statusColor = Colors.green;
  } else if (order.status == 'Canceled') {
    statusColor = Colors.red;
  }

  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    elevation: 0.0,
    color: AppColor.boxColors,
    child: Padding(
      padding:  EdgeInsets.symmetric(horizontal: 16.0.w,vertical: 16.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isOngoing)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.status,
                  style: AppTextStyles.buttonTextStyle
                      .copyWith(color: statusColor,fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8.h),
              ],
            ),
          SizedBox(height: 8.h),

          Row(
            children: [
              ClipRRect(borderRadius: BorderRadius.circular(16.r),
                child: Image.asset("assets/images/Image.png",fit:BoxFit.cover ,height: 80.h,width: 80.w,),),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(order.title,
                        style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),

                    SizedBox(height: 4.h),
                    Text('${order.price}  |  ${order.items} ',style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.normal)),
                  ],
                ),
              ),
              Text(order.orderNumber, style: TextStyle(color: Colors.grey)),
            ],
          ),
          SizedBox(height: 16.h),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 8.0.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: isOngoing
                  ? [
                buildButton(text:'Track Order',bgColor:AppColor.primaryColor,textColor: Colors.white,onPressed: () {
                  navigateTo(context: context,widget: TrackingOrderPage());
                },),
                buildButton(text: '   Cancel   ',bgColor: Colors.white,textColor:AppColor.primaryColor,onPressed: (){

                }),
              ]
                  : [
                buildButton(text: '   Rate   ', bgColor: Colors.white,textColor:AppColor.primaryColor,onPressed: (){

                }),
                buildButton(text: 'Re-Order',bgColor: AppColor.primaryColor,textColor: Colors.white,onPressed:(){

                }),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}