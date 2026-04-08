import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/chef/Home/cubit.dart';
import 'package:home_chef/chef/Home/state.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:intl/intl.dart';
import '../../shared/components/constant.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../user_screen/component/appbar_component.dart';
import 'package:home_chef/chef/Model/GroupedOrderModel.dart';

import 'GroupedOrderDetails.dart';
class GroupedOrdersScreen extends StatefulWidget {

  final String statusKey;
  final String title;

   GroupedOrdersScreen({
    Key? key,
    required this.statusKey,
    required this.title,
  }) : super(key: key);


  @override
  State<GroupedOrdersScreen> createState() => _GroupedOrdersScreenState();
}

class _GroupedOrdersScreenState extends State<GroupedOrdersScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = HomeChefSalesCubit.get(context);
    cubit.getGroupedOrdersByStatus(widget.statusKey);
  }
  Widget build(BuildContext context) {

    final cubit = HomeChefSalesCubit.get(context);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (cubit.orders.isEmpty) {
        cubit.getGroupedOrdersByStatus(widget.statusKey);
      }
    });


    var orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<HomeChefSalesCubit, HomeChefSalesStates>(
      listener: (context, state) {
        if (state is GroupedPendingOrdersError) {
          showToast(
            text: "فشل تحميل الطلبات",
            state: ToastStates.EROOR,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            orientation: orientation,
            childActionsLeftLandscape: IconButton(onPressed: () {
              Navigator.pop(context, true);
            }, icon: Icon(Icons.arrow_back_ios_new),),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.title, style: AppTextStyles.searchTextStyle),
              ],
            ),
            context: context,
            visibleRight: false,
          ),
          body: (state is GroupedPendingOrdersLoading && cubit.orders.isEmpty)
              ? Center(child: CircularProgressIndicator())
              : Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),child: Builder(
            builder: (_) {
              if (state is GroupedPendingOrdersError && cubit.orders.isEmpty) {
                return Center(child: Text('فشل التحميل، حاول مرة أخرى'));
              }

              if (cubit.orders.isEmpty) {
                return ListView(
                  children: [
                    SizedBox(height: 100),
                    Center(child: Text('لا يوجد طلبات حالياً')),
                  ],
                );
              }

              return ListView.separated(
                itemCount: cubit.orders.length,
                separatorBuilder: (_, __) => SizedBox(height: 16.h),
                itemBuilder: (_, index) {
                  return _buildOrderItem(
                    order: cubit.orders[index],
                    context: context,
                    orientation: orientation,
                    onRefresh: () {
                      cubit.getGroupedOrdersByStatus(widget.statusKey);
                    },
                  );
                },
              );
            },
          ),

          ),
        );
      },
    );
  }

  Widget _buildOrderItem({
    required GroupedOrderModel order,
    required BuildContext context,
    required Orientation orientation,
    required VoidCallback onRefresh,
  }) {
    final imageSize = orientation == Orientation.portrait ? 90.w : 70.w;

    return InkWell(
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => GroupedOrderDetails(
              order: order,
              onStatusChange: (status) {
                Navigator.pop(context, true); // ترجع true عند أي تغيير
              },
            ),
          ),
        );

        if (result == true) {
          // ✅ إعادة تحميل البيانات فقط عند وجود تعديل
          onRefresh();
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
                child: order.user != null && order.user!.profileImage!.isNotEmpty
                    ? Image.network(
                  '$api${order.user!.profileImage}',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Image.asset("assets/images/Image.png", fit: BoxFit.cover),
                )
                    : Image.asset("assets/images/Image.png", fit: BoxFit.cover),
              ),
            ),
            SizedBox(width: 16.w),
            // التفاصيل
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
                        DateFormat.Hm().format(DateTime.parse(order.createdAt)),
                        style: AppTextStyles.bodyTextStyle,
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Text(order.deliveryMethod, style: AppTextStyles.bodyTextStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
