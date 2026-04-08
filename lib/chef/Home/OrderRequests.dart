import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../shared/components/components.dart';
import '../../shared/components/constant.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../user_screen/component/appbar_component.dart';
import '../Model/GroupedOrderModel.dart';
import 'GroupedOrderDetails.dart';
import 'cubit.dart';
import 'state.dart';

class OrderRequestsScreen extends StatelessWidget {
  const OrderRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GroupedOrderModel order;

    final orientation = MediaQuery.of(context).orientation;
    final cubit = HomeChefSalesCubit.get(context);

    return BlocConsumer<HomeChefSalesCubit, HomeChefSalesStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final orders = cubit.orders;

        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            orientation: orientation,
            title: Text('Order Requests', style: AppTextStyles.searchTextStyle),
            context: context,
            leadingWidget: backIconsRight(onPressed: () => Navigator.pop(context)),
            visibleRight: false,
          ),
          body: state is GroupedPendingOrdersLoading
              ? const Center(child: CircularProgressIndicator())
              : orders.isEmpty
              ? Center(
            child: Text(
              "لا يوجد طلبات حالياً",
              style: AppTextStyles.categoriesTextStyle,
            ),
          )
              : Padding(
            padding: EdgeInsets.all(16.w),
            child: ListView.separated(
              itemCount: orders.length,
              separatorBuilder: (_, __) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                final order = orders[index];
                final createdAt = DateTime.parse(order.createdAt);
                final formattedDate = DateFormat.yMMMd().format(createdAt);
                final formattedTime = DateFormat.Hm().format(createdAt);

                final image = order.user!.profileImage;
                final imageUrl = image != null && image.isNotEmpty ? "$api$image" : null;

                return InkWell(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GroupedOrderDetails( order: order),
                      ),
                    );
                    if (result == true) {
                      cubit.getAllGroupedOrders(); // ✅ تحديث بعد الرجوع
                    }
                 },
                  child: Container(
                    padding: EdgeInsets.all(12.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 35.r,
                          backgroundImage: imageUrl != null
                              ? NetworkImage(imageUrl)
                              : const AssetImage("assets/images/Image.png")
                          as ImageProvider,
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.user!.fullName ?? 'No Name',
                                style: AppTextStyles.categoriesTextStyle.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "Status: ${order.status}",
                                style: AppTextStyles.bodyTextStyle,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("Date: $formattedDate",
                                      style: AppTextStyles.bodyTextStyle),
                                  Text("Time: $formattedTime",
                                      style: AppTextStyles.bodyTextStyle),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
