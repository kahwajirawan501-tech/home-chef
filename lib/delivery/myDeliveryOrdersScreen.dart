import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/delivery/cubit/cubit.dart';
import 'package:home_chef/delivery/cubit/states.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/cubit.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';
import 'package:intl/intl.dart' as intt;

class AcceptedOrdersScreen extends StatelessWidget {
  const AcceptedOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {


    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DeliveryCubit,DeliveryStates>(
      listener: (context, state) {
        if(state is MarkPickedUpOrderSuccessState){
          showToast(text: "The order status has been updated to picked up.".tr, state: ToastStates.SUCCESS);
          DeliveryCubit.get(context).getAcceptOrderForDelivery(idDelivery:CacheHelper.getData(key: "role"));

        }
        if(state is MarkPickedUpOrderErrorState){
          showToast(text: "error".tr, state: ToastStates.SUCCESS);
        }

        if(state is MarkDeliveredOrderSuccessState){
          showToast(text: "The order status has been updated to delivered.".tr, state: ToastStates.SUCCESS);
          DeliveryCubit.get(context).getAcceptOrderForDelivery(idDelivery:CacheHelper.getData(key: "role"));

        }
        if(state is MarkDeliveredOrderErrorState){
          showToast(text: "error".tr, state: ToastStates.SUCCESS);
        }
        if(state is DeletedDeliverySuccessState){
          DeliveryCubit.get(context).getAcceptOrderForDelivery(idDelivery:CacheHelper.getData(key: "role"));

        }

      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
            backgroundColor: AppColor.backgroundColor,
            appBar: appbar(
              orientation: orientation,
              title: Text("My current requests".tr, style: AppTextStyles.searchTextStyle),
              context: context,
              leadingWidget: Directionality.of(context) == TextDirection.rtl
                  ? backIconsRight(onPressed: () => Navigator.pop(context))
                  : backIconsLeft(onPressed: () => Navigator.pop(context)),
              visibleRight: false,
            ),
            body:DeliveryCubit.get(context).acceptOrder.isNotEmpty? ListView.separated(
              padding: EdgeInsets.all(16.w),
              itemCount: DeliveryCubit.get(context).acceptOrder.length,
              separatorBuilder: (_, __) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                final order = DeliveryCubit.get(context).acceptOrder[index];
                final items = order.items ?? [];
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
                      Row(children: [
                        Spacer(),
                        GestureDetector(
                            onTap:  () {
                              DeliveryCubit.get(context).deletedAcceptedOrder(idOrder: order.id!);
                            },
                            child: Image.asset("assets/images/deleteicon.png",)),
                      ],),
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
                                          "${"Price: ".tr}${meal?.price?.toString() ?? "Not available".tr} ${"S.P".tr}",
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
                      Row(
                        children: [
                          Icon(Icons.store, size: 16.spMin, color: AppColor.primaryColor),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text("${"From: ".tr}${order.items?.isNotEmpty == true ? order.items!.first.meal?.chefId?.fullName
                                ?? "Unknown".tr : "Unknown".tr}", style: TextStyle(fontSize: 12.spMin)),
                          ),
                          IconButton(
                            icon: Icon(Icons.call, color: AppColor.primaryColor, size: 18),
                            onPressed: () {},
                          ),
                        ],
                      ),
                      Align(//Track the chef's location
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () {
                            final role = CacheHelper.getData(key: "role");
                            final userId = CacheHelper.getData(key: "id");
                            String? orderAtTime=order.createdAt;
                            DateTime dateTime = DateTime.parse(orderAtTime!).toLocal(); // لضبط التوقيت المحلي
                            String formatted = intt.DateFormat('dd MMM, hh:mm a').format(dateTime);

                            String? chefName=order.items![0].meal!.chefId!.fullName;
                            String? chefProfileImage=order.items![0].meal!.chefId!.profileImage;
                            String? username=order.user!.fullName;


                            final simplifiedItems = order.items
                                ?.where((item) => item.meal != null && item.quantity != null)
                                .map((item) => {
                              'name': item.meal!.name,
                              'quantity': item.quantity,
                            })
                                .toList();
                            Navigator.push(

                              context,
                              MaterialPageRoute(
                                builder: (context) => BlocProvider<LocationCubit>(
                                  create: (context) => LocationCubit(requestId:order.id.toString(),
                                      deliveryMethod: order.deliveryMethod,
                                      userId: order.items![0].meal!.chefId!.id!,role: "chef",userLocation:
                                      LatLng(order.items![0].meal!.chefId!.addresses![0].lat!,
                                          order.items![0].meal!.chefId!.addresses![0].lng !)  ),
                                  child: TrackingOrderPage(
                                    deliveryMethod: order.deliveryMethod!,

                                    orderId:order.id.toString() ,
                                    lat:order.items![0].meal!.chefId!.addresses![0].lat! ,
                                    lng: order.items![0].meal!.chefId!.addresses![0].lng !,
                                    formatted: formatted,
                                    chefName: chefName,
                                    chefProfileImage: chefProfileImage,
                                    simplifiedItems: simplifiedItems,

                                    phoneNumberUser:order.items![0].meal!.chefId!.phoneNumber! ,
                                    imageUser: order.items![0].meal!.chefId!.profileImage.toString(),
                                    userName: chefName,

                                    deliveryFullName: " ",
                                    phoneNumberDelivery: " ",
                                    imageDelivery: " ",
                                    StateOrder: order.status!,
                                    indexOrder: index,
                                  ),
                                ),
                              ),
                            );
                          },
                          icon: Icon(Icons.location_searching, size: 16.sp, color: AppColor.primaryColor),
                          label: Text("Track the chef's location".tr, style: TextStyle(fontSize: 12.sp, color:AppColor.primaryColor)),
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16.spMin, color: HexColor("#059C6A")),

                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text(  "${"To: ".tr}${order.user?.fullName ?? "Unknown".tr}", style: TextStyle(fontSize: 12.spMin)),
                          ),
                          IconButton(
                            icon: Icon(Icons.call, color:HexColor("#059C6A"), size: 18),
                            onPressed: () {},
                          ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () {
                            final role = CacheHelper.getData(key: "role");
                            final userId = CacheHelper.getData(key: "id");
                            String? orderAtTime=order.createdAt;
                            DateTime dateTime = DateTime.parse(orderAtTime!).toLocal(); // لضبط التوقيت المحلي
                            String formatted = intt.DateFormat('dd MMM, hh:mm a').format(dateTime);

                            String? chefName=order.items![0].meal!.chefId!.fullName;
                            String? chefProfileImage=order.items![0].meal!.chefId!.profileImage;
                            String? username=order.user!.fullName;


                            final simplifiedItems = order.items
                                ?.where((item) => item.meal != null && item.quantity != null)
                                .map((item) => {
                              'name': item.meal!.name,
                              'quantity': item.quantity,
                            })
                                .toList();
                            Navigator.push(

                              context,
                              MaterialPageRoute(
                                builder: (context) => BlocProvider<LocationCubit>(
                                  create: (context) => LocationCubit(requestId:order.id.toString(),
                                      deliveryMethod: order.deliveryMethod,

                                      userId: order.user!.id!,role: "user",userLocation:LatLng(order.address!.lat!, order.address!.lng !)  ),
                                  child: TrackingOrderPage(
                                    deliveryMethod: order.deliveryMethod!,

                                    orderId:order.id.toString() ,
                                    lat:order.address!.lat! ,
                                    lng:order.address!.lng !,
                                    formatted: formatted,
                                    chefName: chefName,
                                    chefProfileImage: chefProfileImage,
                                    simplifiedItems: simplifiedItems,

                                    phoneNumberUser: order.user!.phoneNumber.toString(),
                                    imageUser: order.user!.profileImage.toString(),
                                    userName:order.user!.fullName ,

                                    deliveryFullName: " ",
                                    phoneNumberDelivery:" " ,
                                    imageDelivery: " ",
                                    StateOrder: order.status!,
indexOrder: index,
                                  ),
                                ),
                              ),
                            );
                          },
                          icon: Icon(Icons.navigation, size: 16.spMin, color:HexColor("#059C6A")),
                          label: Text("Track the user's location".tr, style: TextStyle(fontSize: 12.spMin, color:HexColor("#059C6A"))),
                        ),
                      ),
                      SizedBox(height: 12.h),

                      // Action Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [

                          buttonSheet(

                            onPressed: () {
                              DeliveryCubit.get(context).putMarkPickedUpOrder(idOrder: order.id!);
                            },
                            text: "Order receipt".tr,
                            color: Colors.white,
                            colorBackground:order.status=="assignedToDelivery"? AppColor.primaryColor:Colors.grey,
                            width: 90.w,//413DFB
                            height: 30.h,
                            fontSize: 10.spMin,
                            isEnabled: order.status=="assignedToDelivery"?true:false
                          ),
                          buttonSheet(
                            onPressed: () {
                              DeliveryCubit.get(context).putMarkDeliveredOrder(idOrder: order.id!);

                            },
                            text: "Delivered".tr,
                            color: Colors.white,
                            colorBackground:order.status=="pickedUp"? HexColor("#059C6A"):Colors.grey,
                            width: 90.w,
                            height: 30.h,
                            fontSize: 10.spMin,
                              isEnabled: order.status=="pickedUp"?true:false
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ):Center(child: Padding(
              padding:  EdgeInsets.symmetric(horizontal:16.w,vertical: 16.h),
              child: Text("not found".tr,style:AppTextStyles.textFieldStyle,),
            ),),
          ),
          if (state is MarkDeliveredOrderLoadingState||state is MarkPickedUpOrderLoadingState||state is DeletedDeliveryLoadingState)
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
