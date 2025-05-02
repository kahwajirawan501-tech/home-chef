import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/notificatio/notificationModel.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificatioScreenState();
}

class _NotificatioScreenState extends State<NotificationScreen> {
  final List<NotificationModel> notification = [
    NotificationModel(fromName: 'Pizza Hut', description: 'the order accept', time: '20 min ago', image: "assets/images/cheff.png",),
    NotificationModel(fromName: 'McDonald', description: 'the order accept', time: '20 min ago', image: "assets/images/cheff.png", ),
    NotificationModel(fromName: 'Starbucks', description: 'the order accept', time: '20 min ago', image: "assets/images/cheff.png", ),
  ];
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar:appbar(
          orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notification',style: AppTextStyles.searchTextStyle,),

            ],
          ), context: context,
          leadingWidget: Builder(

              builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                Navigator.pop(context);
              },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                Navigator.pop(context);

              },):Text("")
          ),
          visibleRight: false),
      body:_buildOrdersList(notification) ,
    );
  }
  Widget _buildOrdersList(List<NotificationModel> orders, ) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Column(
          children: [
            _buildOrderCard(order),
          ],
        );
      },
    );
  }

  Widget _buildOrderCard(NotificationModel order) {


    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0.0,
      color: AppColor.boxColors,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.0.w,vertical: 16.0.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                ClipRRect(borderRadius: BorderRadius.circular(16.r),
                  child: Image.asset(order.image,fit:BoxFit.cover ,height: 80.h,width: 80.w,),),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.fromName,
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),

                      SizedBox(height: 4.h),
                      Text(order.description,style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.normal)),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 8.0.w),
              child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                  _buildButton('see more',AppColor.primaryColor, Colors.white,onPressed: () {
                    navigateTo(context: context,widget: MyOrdersScreen());})
                ]

              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color bgColor, Color textColor,{ final VoidCallback? onPressed}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        side: BorderSide(color: textColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: textColor)),
    );
  }
}
