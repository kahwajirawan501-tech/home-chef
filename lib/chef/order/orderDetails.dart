import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:home_chef/chef/order/cubit.dart';
import 'package:home_chef/chef/order/state.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

import '../../shared/components/constant.dart';

class OrderDetails extends StatefulWidget {
  final String orderId;

  const OrderDetails({super.key, required this.orderId});

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails> {
  @override
  void initState() {
    super.initState();
    OrderCubit.get(context).getOrderById(widget.orderId);
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final cubit = OrderCubit.get(context);

    return BlocConsumer<OrderCubit, OrderStates>(
      listener: (context, state) {
        if (state is OrderStatusSuccessState) {
          showToast(
            text: "\u062a\u0645 \u062a\u062d\u062f\u064a\u062b \u062d\u0627\u0644\u0629 \u0627\u0644\u0637\u0644\u0628 \u0625\u0644\u0649 ${state.order.status}",
            state: ToastStates.SUCCESS,
          );
          Navigator.pop(context, true);
        } else if (state is OrderStatusErrorState) {
          showToast(text: state.error.toString(), state: ToastStates.EROOR);
        }
      },
      builder: (context, state) {
        final order = cubit.order;

        if (order == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final formattedDate = DateFormat.yMMMd().format(DateTime.parse(order.createdAt));
        final formattedTime = DateFormat.Hm().format(DateTime.parse(order.createdAt));

        final profileImagePath = order.user?.profileImage;
        final profileImageUrl = (profileImagePath != null && profileImagePath.isNotEmpty)
            ? "$api$profileImagePath"
            : null;

        return Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            orientation: orientation,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text('Details', style: AppTextStyles.searchTextStyle)],
            ),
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
                          Text(order.user?.fullName ?? 'No Name',
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8.h),
                          Text(order.user?.email ?? '', style: TextStyle(color: Colors.grey[600])),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  buildDetailItem("Delivery Method", order.deliveryMethod),
                  buildDetailItem("Date", formattedDate),
                  buildDetailItem("Hour", formattedTime),
                  if (order.note != null) buildDetailItem("Special Request", order.note!),
                  SizedBox(height: 24.h),
                  Text("Order Items", style: AppTextStyles.searchTextStyle),
                  SizedBox(height: 8.h),
                  ...?order.detailedItems?.map((item) {
                    final photoPath = item.meal.photos != null && item.meal.photos.isNotEmpty
                        ? item.meal.photos.first
                        : null;

                    final mealImageUrl = (photoPath != null && photoPath.isNotEmpty)
                        ? "$api$photoPath"
                        : null;

                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.r),
                            child: mealImageUrl != null
                                ? Image.network(
                              mealImageUrl,
                              width: 80.w,
                              height: 80.w,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Image.asset(
                                "assets/images/Image.png",
                                width: 80.w,
                                height: 80.w,
                                fit: BoxFit.cover,
                              ),
                            )
                                : Image.asset(
                              "assets/images/Image.png",
                              width: 80.w,
                              height: 80.w,
                              fit: BoxFit.cover,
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
                                Text("Ingredients: ${item.meal.ingredients}"),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  SizedBox(height: 24.h),
                  if (order.address != null) ...[
                    Text("Delivery Address", style: AppTextStyles.searchTextStyle),
                    buildDetailItem("Label", order.address?.labelAs ?? ''),
                    buildDetailItem("Apartment", order.address!.appartment ?? ''),
                    buildDetailItem("Coordinates", "${order.address!.lat}, ${order.address!.lng}"),
                  ],
                ],
              ),
            ),
          ),
          bottomNavigationBar: Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: AppColor.boxColors,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.r),
                topRight: Radius.circular(30.r),
              ),
            ),
            child: orientation == Orientation.portrait
                ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                button(
                  onPressed: () => _handleOrderAction(context, cubit, "accepted"),
                  text: "Accept",
                ),
                SizedBox(height: 16.h),
                button(
                  onPressed: () => _handleOrderAction(context, cubit, "rejected"),
                  text: "Reject",
                ),
              ],
            )
                : Row(
              children: [
                Expanded(
                  child: button(
                    onPressed: () => _confirmAndHandle(context, cubit, "accepted"),
                    text: "Accept",
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: button(
                    onPressed: () => _confirmAndHandle(context, cubit, "rejected"),
                    text: "Reject",
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleOrderAction(BuildContext context, OrderCubit cubit, String status) {
    final order = cubit.order;
    if (order != null) {
      cubit.updateOrderStatus(order.id, status);
    } else {
      showToast(text: "\u0627\u0644\u0637\u0644\u0628 \u063a\u064a\u0631 \u0645\u062a\u0648\u0641\u0631 \u062d\u0627\u0644\u064a\u0627\u064b", state: ToastStates.EROOR);
    }
  }

  Future<void> _confirmAndHandle(BuildContext context, OrderCubit cubit, String status) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("\u062a\u0623\u0643\u064a\u062f"),
        content: Text("\u0647\u0644 \u0623\u0646\u062a \u0645\u062a\u0623\u0643\u062f \u0645\u0646 ${status == 'accepted' ? '\u0642\u0628\u0648\u0644' : '\u0631\u0641\u0636'} \u0647\u0630\u0627 \u0627\u0644\u0637\u0644\u0628؟"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text("\u0625\u0644\u063a\u0627\u0621")),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: Text("\u062a\u0623\u0643\u064a\u062f")),
        ],
      ),
    );

    if (confirm == true) {
      _handleOrderAction(context, cubit, status);
    }
  }

  Widget buildDetailItem(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch, fontWeight: FontWeight.bold)),
          SizedBox(height: 4.h),
          Text(value, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories)),
        ],
      ),
    );
  }
}
