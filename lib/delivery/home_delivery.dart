import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/delivery/availableOrdersStyledScreen.dart';
import 'package:home_chef/delivery/cubit/cubit.dart';
import 'package:home_chef/delivery/cubit/states.dart';
import 'package:home_chef/delivery/myDeliveryOrdersScreen.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/drawer.dart';

class DeliveryHomeScreen extends StatefulWidget {
  const DeliveryHomeScreen({super.key});

  @override
  State<DeliveryHomeScreen> createState() => _DeliveryHomeScreenState();
}

class _DeliveryHomeScreenState extends State<DeliveryHomeScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Call the API every second
    _timer = Timer.periodic(Duration(seconds: 10), (_) {
      DeliveryCubit.get(context).getPendingOrderForDelivery();
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when the screen is disposed
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DeliveryCubit,DeliveryStates>(
      listener: (context, state) =>{

      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
            backgroundColor: AppColor.backgroundColor,
            appBar: appbar(
              orientation: orientation,
              title: Column(
             //   crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('HomeChef', style: AppTextStyles.appBarTextStyle.copyWith(fontSize: 18)),
               //    Row(
               //      children: [
               //        Text(
               //          "Home",
               //          style: AppTextStyles.buttonTextStyle.copyWith(
               //            color: AppColor.appBarColors,
               //          ),
               //        ),
               //      ],
               //    ),
                ],
              ),
              context: context,
              leadingWidget: Builder(
                builder: (context) => menuDrawer(onTap: () => Scaffold.of(context).openDrawer()),
              ),
              visibleRight: true,
            ),
            drawer: const DrawerScreen(),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.0.w, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome, are you ready for the delivery?".tr,
                      style: AppTextStyles.searchTextStyle.copyWith(color: HexColor("#1E1D1D"))),

                  SizedBox(height: 24.h),

                  Row(
                    children: [
                      // Running Orders card
                      _buildHomeCard(
                        context: context,
                        count: DeliveryCubit.get(context).pendingOrder.length,
                        label: "Available delivery".tr,
                        onTap: () {
                          navigateTo(context: context,widget: AvailableOrdersStyledScreen());
                        },
                      ),

                      SizedBox(width: 12.w),

                      // Order Requests card
                      _buildHomeCard(
                        context: context,
                        count: DeliveryCubit.get(context).acceptOrder.length,
                        label: "My current requests".tr,
                        onTap: () {
                          navigateTo(context: context,widget: AcceptedOrdersScreen());
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          if (state is PendingDeliveryLoadingState||state is AcceptDeliveryLoadingState)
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

  Widget _buildHomeCard({
    required BuildContext context,
    required int count,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          //
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                spreadRadius: 1,
                blurRadius: 6,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                count.toString().padLeft(2, '0'),
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: HexColor("#1E1D1D"),
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
