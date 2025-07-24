import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:home_chef/delivery/DeliveryLocationMapScreen.dart';
import 'package:home_chef/delivery/cubit/cubit.dart';
import 'package:home_chef/delivery/cubit/states.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

class AvailableOrdersStyledScreen extends StatefulWidget {
  const AvailableOrdersStyledScreen({super.key});

  @override
  State<AvailableOrdersStyledScreen> createState() => _AvailableOrdersStyledScreenState();
}

class _AvailableOrdersStyledScreenState extends State<AvailableOrdersStyledScreen> {
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DeliveryCubit, DeliveryStates>(
      listener: (context, state) {
        if(state is AcceptOrderDeliverySuccessState){
          DeliveryCubit.get(context).getPendingOrderForDelivery();
          DeliveryCubit.get(context).getAcceptOrderForDelivery(idDelivery:CacheHelper.getData(key: "role"));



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
                  Text('Available Orders'.tr, style: AppTextStyles.searchTextStyle),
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
            body:DeliveryCubit.get(context).pendingOrder.isNotEmpty? ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: DeliveryCubit.get(context).pendingOrder.length,
              separatorBuilder: (_, __) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {

                final order = DeliveryCubit.get(context).pendingOrder[index];

                final items = order.items ?? [];
                final deliveryLocation = LatLng(order.address!.lat!, order.address!.lng!);

                return Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Items List
                      if (items.isNotEmpty)
                        Column(
                          children: items.map((item) {
                            final meal = item.meal;
                            final photo = (meal?.photos?.isNotEmpty ?? false)
                                ? meal!.photos!.first
                                : null;

                            return Padding(
                              padding: EdgeInsets.only(bottom: 8.h),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(16.r),
                                    child: photo != null
                                        ? Image.network(
                                      api+photo,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    )
                                        : Image.asset(
                                      imageCopy,
                                      width: 60,
                                      height: 60,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          meal?.name ?? "Name not available".tr,
                                          style: AppTextStyles.textFieldStyle.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          "${"Price: ".tr}${meal?.price?.toString() ?? 'Not available'.tr} ${ "S.P".tr}",
                                          style: TextStyle(fontSize: 12.spMin, color: Colors.black87),
                                        ),
                                        SizedBox(height: 2.h),
                                        Text(
                                          "${"Quantity: ".tr}${item.quantity?.toString() ?? '0'}",
                                          style: TextStyle(fontSize: 12.spMin, color: Colors.black87),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        )
                      else
                        Center(
                          child: Text("There are no items that need to be delivered.".tr,
                              style: TextStyle(color: Colors.red, fontSize: 12.spMin)),
                        ),

                      SizedBox(height: 8.h),
                      Divider(),
                      SizedBox(height: 8.h),

                      // Location Info
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.store, size: 16.spMin, color: AppColor.primaryColor),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: Text(
                                  "${"From: ".tr}${order.items?.isNotEmpty == true ? order.items!.first.meal?.chefId?.fullName
                                      ?? "Unknown".tr : "Unknown".tr}",
                                  style: TextStyle(fontSize: 12.spMin),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Icon(Icons.location_on, size: 16.spMin, color: Colors.green),
                              SizedBox(width: 6.w),
                              Expanded(
                                child: Text(
                                  "${"To: ".tr}${order.user?.fullName ?? "Unknown".tr}",
                                  style: TextStyle(fontSize: 12.spMin),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                           //   Icon(Icons.map, size: 16.sp, color: Colors.orange),
                              SizedBox(width: 6.w),
                              Expanded(
                                child:FutureBuilder<String>(

                                  future: getDetailedAddressFromLatLng(deliveryLocation),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState == ConnectionState.waiting) {
                                      return Text("Loading the location...".tr);
                                    } else if (snapshot.hasError || snapshot.data == null) {
                                      return Text("Failed to load the address".tr);
                                    } else {
                                      return Text("${"Delivery address: ".tr}${snapshot.data!}",
                                          style: TextStyle(fontSize: 12));
                                    }
                                  },
                                )

                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          TextButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DeliveryLocationMapScreen(
                                    deliveryLatLng: deliveryLocation,
                                  ),
                                ),
                              );
                            },
                            icon: Icon(Icons.map, color: AppColor.primaryColor),
                            label: Text(
                              "Show the map".tr,
                              style: TextStyle(
                                color: AppColor.primaryColor,
                                fontWeight: FontWeight.w500,
                                fontSize: 12.spMin,
                              ),
                            ),
                          ),

                        ],
                      ),

                      SizedBox(height: 12.h),

                      /// Footer Buttons
                      Row(
                        children: [
                          const Spacer(),
                          buttonSheet(
                            onPressed: () {
                              DeliveryCubit.get(context).putAcceptOrder(idOrder: order.id!);
                            },
                            text: "Acceptance Order".tr,
                            color: Colors.white,
                            colorBackground:(order.status=="accepted"||order.status=="searching_for_delivery")? AppColor.primaryColor:Colors.grey,
                            width: 70.w,
                            height: 30.h,
                            fontSize: 10.spMin,
                              isEnabled: (order.status=="accepted"||order.status=="searching_for_delivery")?true:false

                          ),
                          SizedBox(width: 8.w),
                          buttonSheet(
                            onPressed: () {},
                            text: "Cancel Order".tr,
                            color: AppColor.primaryColor,
                            colorBackground: Colors.white,
                            width: 70.w,
                            height: 30.h,
                            fontSize: 10.spMin,
                          ),
                        ],
                      )

                    ],
                  ),
                );
              },
            ):Center(child: Padding(
      padding:  EdgeInsets.symmetric(horizontal:16.w,vertical: 16.h),
      child: Text("not found".tr,style:AppTextStyles.textFieldStyle,),
    ),),
          ),
//                     ||state is AcceptDeliveryLoadingState  لطلبات التي قبلها احد الدلفري
          if (state is PendingDeliveryLoadingState||state
          is AcceptOrderDeliveryLoadingState)//عندما يختار الدلفري الطلب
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
}
