import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:home_chef/Model/notification_model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  late Box<NotificationModel> notificationBox;

  @override
  void initState() {
    super.initState();
    notificationBox = Hive.box<NotificationModel>('notificationsBox');

    // لو الصندوق فارغ، نضيف بيانات وهمية
    if (notificationBox.isEmpty) {
      notificationBox.addAll([
        NotificationModel(
          title: 'طلب جديد',
          body: 'لديك طلب جديد من المستخدم.',
          role: 'chef',
          timestamp: DateTime.now().toIso8601String(),
          data: {
            'userName': 'محمد',
            'items': [
              {'name': 'بيتزا', 'quantity': 2, 'note': 'بدون زيتون'},
              {'name': 'سلطة', 'quantity': 1},
            ],
          },
        ),
        NotificationModel(
          title: 'order accept',
          body: 'accept order from chef',
          role: 'user',
          timestamp: DateTime.now().subtract(Duration(minutes: 10)).toIso8601String(),
          data: {
            'chefName': 'الشيف أحمد',
            'status': 'accepted',
          },
        ),
        NotificationModel(
          title: 'new order',
          body: 'found a new order',
          role: 'delivery',
          timestamp: DateTime.now().subtract(Duration(hours: 1)).toIso8601String(),
          data: {
            'chefName': 'chef ali',
            'deliveryAddress': 'Damacs',
            'deliveryTime': '20:30',
          },
        ),
      ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: appbar(
        orientation: orientation,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Notifications', style: AppTextStyles.searchTextStyle),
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
      body: ValueListenableBuilder(
        valueListenable: notificationBox.listenable(),
        builder: (context, box, _) {
          final notifications = box.values.toList().reversed.toList();
          if (notifications.isEmpty) {
            return const Center(child: Text("لا توجد إشعارات حاليًا"));
          }
          return ListView.builder(
            padding: EdgeInsets.all(16.r),
            itemCount: notifications.length,
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return _buildNotificationCard(notification, index);
            },
          );
        },
      ),
    );
  }

  Widget _buildNotificationCard(NotificationModel notification , int index) {
    final role = notification.role;
    final data = notification.data;
    final title = notification.title;
    final body = notification.body;

    Widget content;

    switch (role) {
      case 'chef':
        String userName = data['userName'] ?? '';
        List items = data['items'] ?? [];
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),
            SizedBox(height: 6.h),
            Text(" من: $userName", style: TextStyle(fontSize: 14.sp, color: AppColor.textColorSearch)),
            ...items.map<Widget>((item) {
              return Text(
                "${item['name']} × ${item['quantity']} ( ${item['note'] ?? ''})",
                style: TextStyle(fontSize: 14.sp, color: AppColor.textColorSearch),
              );
            }).toList(),
          ],
        );
        break;

      case 'user':
        String chefName = data['chefName'] ?? '';
        String status = data['status'] ?? '';
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),
            SizedBox(height: 6.h),
            Text("من: $chefName", style: TextStyle(color: AppColor.textColorSearch, fontSize: 14.sp)),
            Text(body, style: TextStyle(color: AppColor.textColorSearch, fontSize: 14.sp)),
          ],
        );
        break;

      case 'delivery':
        String chefName = data['chefName'] ?? '';
        String address = data['deliveryAddress'] ?? '';
        String time = data['deliveryTime'] ?? '';
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),
            SizedBox(height: 6.h),
            Text("من: $chefName", style: TextStyle(color: AppColor.textColorSearch, fontSize: 14.sp)),
            Text("العنوان: $address", style: TextStyle(color: AppColor.textColorSearch)),
            Text("الوقت: $time", style: TextStyle(color: AppColor.textColorSearch)),
          ],
        );
        break;

      default:
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch)),
            SizedBox(height: 6.h),
            Text(body, style: TextStyle(color: AppColor.textColorSearch, fontSize: 14.sp)),
          ],
        );
    }

    return Card(
      color: AppColor.boxColors,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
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
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('See More',style: AppTextStyles.textFieldStyle,)


                  ],
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                notificationBox.deleteAt(notificationBox.length - 1 - index);
              },
                child: Icon(Icons.close,color: AppColor.primaryColor,))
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
