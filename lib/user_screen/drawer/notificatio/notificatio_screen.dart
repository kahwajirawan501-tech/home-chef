import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:home_chef/Model/notificationModel.dart';
import 'package:home_chef/Model/notification_model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late Box<NotificationModel> notificationBox;



  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    return BlocConsumer<DrawerCubit ,DrawerStates>(
      listener: (context, state) {
if(state is GetNotificationErrorStateStates){
  showToast(text: state.message, state: ToastStates.SUCCESS);
}
      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
            backgroundColor: AppColor.backgroundColor,
            appBar: appbar(
              orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Notifications".tr, style: AppTextStyles.searchTextStyle),
                ],
              ),
              context: context,
              leadingWidget: Builder(
                builder: (context) => Directionality.of(context) == TextDirection.rtl
                    ? backIconsRight(onPressed: () => Navigator.pop(context))
                    : backIconsLeft(onPressed: () => Navigator.pop(context)),
              ),
              visibleRight: false,
            ),
            body:ListView.builder(
              padding: EdgeInsets.all(16.r),
              itemCount: DrawerCubit.get(context).notification.length,
              itemBuilder: (context, index) {
                final notification = DrawerCubit.get(context).notification[index];
                return Column(
                  children: [
                     if(DrawerCubit.get(context).notification.isNotEmpty)
                    _buildNotificationCard(notification, index),
                    Container(width:double.infinity ,height: 1.5.h,color:Colors.grey.shade200,),

                    if(DrawerCubit.get(context).notification.isEmpty)
                      Center(child: Text("There are no notifications yet.".tr),)
                  ],
                );
              },
            )
          ),
          if (state is GetNotificationLoadStateStates)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor,),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModelS notification , int index) {
    final orderId=notification.userId;
    final fullName=notification.userInfo!.fullName;
    final role=notification.userInfo!.role;
    final title = notification.title;
    final body = notification.body;

    Widget content;

    switch (role) {
      case 'chef':

        content = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.notifications_active_outlined),
            SizedBox(width: 12.w,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title!,style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold),),
                  SizedBox(height: 8,),
                  Text(body!,style: AppTextStyles.textFieldStyle,),
                ],
              ),
            )

          ],
        );
        break;

      case 'user':


        content = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.notifications_active_outlined),
            SizedBox(width: 12.w,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title!,style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold),),
                  SizedBox(height: 8,),
                  Text(body!,style: AppTextStyles.textFieldStyle,),
                ],
              ),
            )

          ],
        );
        break;

      case 'delivery':


        content = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.notifications_active_outlined),
            SizedBox(width: 12.w,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title!,style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold),),
                  SizedBox(height: 8,),
                  Text(body!,style: AppTextStyles.textFieldStyle,),
                ],
              ),
            )

          ],
        );
        break;

      default:

        content = Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.notifications_active_outlined),
            SizedBox(width: 12.w,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title!,style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold),),
                  SizedBox(height: 8,),
                  Text(body!,style: AppTextStyles.textFieldStyle,),
                ],
              ),
            )

          ],
        );
    }

    return Card(
      color: AppColor.backgroundColor,
elevation: 0.0,
    //  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      margin: EdgeInsets.only(bottom: 12.h),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Stack(
          alignment: Directionality.of(context) == TextDirection.rtl?Alignment.topLeft:Alignment.topRight,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                content,
            //    SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                 //   Text('See More',style: AppTextStyles.textFieldStyle,)


                  ],
                ),
              ],
            ),
            // GestureDetector(
            //   onTap: () {
            //
            //   },
            //     child: Icon(Icons.notifications,color: AppColor.primaryColor,))
          ],
        ),
      ),
    );
  }

  Widget _buildButton(String text, Color bgColor, Color textColor, {VoidCallback? onPressed}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      ),
      child: Text(text, style: TextStyle(color: textColor, fontSize: 13.sp)),
    );
  }
}
