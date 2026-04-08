import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/chef/Home/RunningOrderDetails.dart';
import 'package:home_chef/chef/Home/cubit.dart';
import 'package:home_chef/chef/Home/state.dart';
import 'package:home_chef/chef/Model/RunningOrderModel.dart';
import 'package:intl/intl.dart';

import '../../shared/components/components.dart';
import '../../shared/components/constant.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../user_screen/component/appbar_component.dart';

class RunningOrdersScreen extends StatefulWidget {
  const RunningOrdersScreen({super.key});

  @override
  State<RunningOrdersScreen> createState() => _RunningOrdersScreenState();
}

class _RunningOrdersScreenState extends State<RunningOrdersScreen> {
  // لتعطيل زر الطلب قيد التحديث فقط
  final Set<String> _updatingIds = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    HomeChefSalesCubit.get(context).getRunningOrders(); // تحديث عند الدخول/الرجوع
  }

  @override
  Widget build(BuildContext context) {
    final cubit = HomeChefSalesCubit.get(context);
    final orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<HomeChefSalesCubit, HomeChefSalesStates>(
      listener: (context, state) async {
        if (state is RunningOrderErrorState) {
          showToast(text: state.error, state: ToastStates.EROOR);
        }

        if (state is OrderStatusRunningSuccessState) {
          showToast(text: "تم تسليم الطلب ✅", state: ToastStates.SUCCESS);
          // بعد نجاح التحديث فقط، رجّع لائحة الـ running من السيرفر
          await HomeChefSalesCubit.get(context).getRunningOrders();
        }

        if (state is OrderStatusRunningErrorState) {
          showToast(text: state.message, state: ToastStates.EROOR);
        }
      },
      builder: (context, state) {
        final isGlobalUpdating = state is OrderStatusRunningLoadingState;

        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            orientation: orientation,
            title: Text('Running Orders', style: AppTextStyles.searchTextStyle),
            context: context,
            visibleRight: false,
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: state is RunningOrderLoadingState
                ? const Center(child: CircularProgressIndicator())
                : ListView.separated(
              itemCount: cubit.runningOrders.length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                return _buildOrderItem(
                  order: cubit.runningOrders[index],
                  context: context,
                  orientation: orientation,
                  isGlobalUpdating: isGlobalUpdating,
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderItem({
    required RunningOrderModel order,
    required BuildContext context,
    required Orientation orientation,
    required bool isGlobalUpdating,
  }) {
    final bool isDelivered = ((order.status ?? '').toLowerCase() == 'delivered') ||
        ((order.status ?? '').toLowerCase() == 'completed');
    final bool isThisUpdating = _updatingIds.contains(order.id);
    final double imageSize = orientation == Orientation.portrait ? 90.w : 70.w;

    return InkWell(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => RunningOrderDetailsScreen(order: order)),
        );
        if (result == true) {
          if (!mounted) return;
          HomeChefSalesCubit.get(context).getRunningOrders();
        }
      },
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: BoxDecoration(
          color: isDelivered ? Colors.green.shade50 : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE0E0E0),
              blurRadius: 8.r,
              offset: const Offset(0, 4),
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
                    color: const Color(0xFFE0E0E0),
                    blurRadius: 6.r,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: ClipOval(
                child: (order.user.profileImage?.isNotEmpty ?? false)
                    ? Image.network(
                  '$api${order.user.profileImage}',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset("assets/images/Image.png", fit: BoxFit.cover),
                )
                    : Image.asset("assets/images/Image.png", fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 16.w),

            // تفاصيل الطلب
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.user.fullName ?? 'No Name',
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
                        DateFormat.Hm().format(DateTime.parse(order.createdAt)),
                        style: AppTextStyles.bodyTextStyle,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(order.deliveryMethod, style: AppTextStyles.bodyTextStyle),
                      ElevatedButton(
                        onPressed: (isDelivered || isThisUpdating)
                            ? null
                            : () => _confirmAndHandle(context, order.id),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          (isDelivered || isThisUpdating) ? Colors.grey : Colors.green,
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                          minimumSize: const Size(0, 0),
                        ),
                        child: Text(
                          isDelivered ? 'Done ✅' : (isThisUpdating ? '...' : 'Done'),
                          style: TextStyle(fontSize: 12.sp, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmAndHandle(BuildContext context, String orderId) async {
    final cubit = context.read<HomeChefSalesCubit>(); // خذه قبل أي await

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("تأكيد"),
        content: const Text("هل أنت متأكد أن الطلب تم تسليمه (delivered)؟"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text("إلغاء")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text("تأكيد")),
        ],
      ),
    );

    if (confirm == true) {
      if (!mounted) return;
      setState(() => _updatingIds.add(orderId));
      try {
        await cubit.updateOrderRunningStatus(orderId, "delivered");
        // لا تستدعي getRunningOrders هنا؛ ال-listener يعملها عند النجاح فقط
      } finally {
        if (mounted) setState(() => _updatingIds.remove(orderId));
      }
    }
  }
}
