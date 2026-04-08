import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:home_chef/chef/Model/RunningOrderModel.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

class RunningOrderDetailsScreen extends StatelessWidget {
  final RunningOrderModel order;

  const RunningOrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    final formattedDate = DateFormat.yMMMd().format(DateTime.parse(order.createdAt));
    final formattedTime = DateFormat.Hm().format(DateTime.parse(order.createdAt));

    final profileImagePath = order.user.profileImage;
    final profileImageUrl = (profileImagePath != null && profileImagePath.isNotEmpty)
        ? "$api$profileImagePath"
        : null;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: appbar(
        orientation: orientation,
        title: Text('Details', style: AppTextStyles.searchTextStyle),
        context: context,
        leadingWidget: backIconsRight(onPressed: () => Navigator.pop(context)),
        visibleRight: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🧑 بيانات المستخدم
              Row(
                children: [
                  CircleAvatar(
                    radius: 60.r,
                    backgroundImage: profileImageUrl != null
                        ? NetworkImage(profileImageUrl)
                        : const AssetImage("assets/images/Image.png") as ImageProvider,
                  ),
                  SizedBox(width: 20.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(order.user.fullName ?? 'No Name',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 8.h),
                      Text(order.user.email ?? '', style: TextStyle(color: Colors.grey[600])),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 24.h),

              // 🗓️ معلومات الطلب
              buildDetailItem("Delivery Method", order.deliveryMethod),
              buildDetailItem("Date", formattedDate),
              buildDetailItem("Hour", formattedTime),

              // 🥘 الطلبات
              if (order.items.isNotEmpty) ...[
                SizedBox(height: 24.h),
                Text("Order Items", style: AppTextStyles.searchTextStyle),
                SizedBox(height: 8.h),
                ...order.items.map((item) {
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // بدون صورة للوجبة
                        Container(
                          width: 80.w,
                          height: 80.w,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Center(
                            child: Icon(Icons.fastfood, size: 30.r, color: Colors.grey[700]),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.meal.name, style: TextStyle(fontWeight: FontWeight.bold)),
                              SizedBox(height: 4.h),
                              Text("Quantity: ${item.quantity}"),
                              Text("Price: ${item.meal.price}"),
                              Text("Details: ${item.meal.details}"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDetailItem(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.buttonTextStyle.copyWith(
            color: AppColor.textColorSearch,
            fontWeight: FontWeight.bold,
          )),
          SizedBox(height: 4.h),
          Text(value, style: AppTextStyles.buttonTextStyle.copyWith(
            color: AppColor.textColorCategories,
          )),
        ],
      ),
    );
  }
}
