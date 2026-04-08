import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/chef/Model/orderModel.dart';
import 'package:home_chef/chef/order/cubit.dart';
import 'package:home_chef/chef/order/orderDetails.dart';
import 'package:home_chef/chef/order/state.dart';
import 'package:intl/intl.dart';
import '../../shared/components/components.dart';
import '../../shared/components/constant.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../user_screen/component/appbar_component.dart';

class PendingOrder extends StatelessWidget {
  const PendingOrder({super.key});

  @override
  Widget build(BuildContext context) {

    final cubit = OrderCubit.get(context);
    if (cubit.orders.isEmpty) {
      cubit.getPendingOrder();
    }

    var orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<OrderCubit, OrderStates>(
      listener: (context, state) {
        if (state is OrderSuccessState) {
          if (state.statusCode == 200) {
          } else if (state.statusCode == 401) {
            showToast(
              text: "The user credentials were incorrect.",
              state: ToastStates.EROOR,
            );
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            orientation: orientation,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('My Pending Order', style: AppTextStyles.searchTextStyle),
              ],
            ),
            context: context,
            visibleRight: false,
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: state is OrderLoadingState
                ? const Center(child: CircularProgressIndicator())
                : cubit.orders.isEmpty
                ? Center(
              child: Text(
                "لا يوجد طلبات معلقة",
                style: AppTextStyles.categoriesTextStyle.copyWith(
                  fontSize: 16.sp,
                  color: Colors.grey,
                ),
              ),
            )
                : ListView.separated(
              itemCount: cubit.orders.length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                return _buildOrderItem(
                  order: cubit.orders[index],
                  context: context,
                  orientation: orientation,
                );
              },
            ),

          ),
        );
      },
    );
  }

  Widget _buildOrderItem({
    required OrderModel order,
    required BuildContext context,
    required Orientation orientation,
  }) {
    final double imageSize = orientation == Orientation.portrait ? 90.w : 70.w;

    return InkWell(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => OrderDetails(orderId: order.id)),
          );

          if (result == true) {
            // ✅ رجعنا من الصفحة بعد تغيير حالة الطلب، نعيد تحميل الطلبات
            OrderCubit.get(context).getPendingOrder();
          }
        },


      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Color(0xFFE0E0E0),
              blurRadius: 8.r,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // صورة المستخدم
            Container(
              width: imageSize,
              height: imageSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFE0E0E0),
                    blurRadius: 6.r,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: ClipOval(
                child: order.user != null &&
                    order.user!.profileImage!.isNotEmpty
                    ? Image.network(
                  '$api${order.user!.profileImage}',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset("assets/images/Image.png",
                          fit: BoxFit.cover),
                )
                    : Image.asset("assets/images/Image.png",
                    fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 16.w),

            // تفاصيل الطلب
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.user?.fullName ?? 'No Name',
                    style: AppTextStyles.categoriesTextStyle.copyWith(
                      color: AppColor.textColorSearch,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order.type, style: AppTextStyles.bodyTextStyle),
                      Text(
                        DateFormat.Hm()
                            .format(DateTime.parse(order.createdAt)),
                        style: AppTextStyles.bodyTextStyle,
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(order.deliveryMethod,
                      style: AppTextStyles.bodyTextStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
