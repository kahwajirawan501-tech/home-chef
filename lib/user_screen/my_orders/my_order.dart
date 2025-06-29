import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_button_component.dart';
import 'package:home_chef/user_screen/component/cart_item_component.dart';
import 'package:home_chef/user_screen/component/myOrderDelivery.dart';
import 'package:home_chef/user_screen/component/myorder_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:home_chef/user_screen/my_orders/orderModel.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';



class MyOrdersScreen extends StatefulWidget {
  @override
  _MyOrdersScreenState createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // final List<OrderModel> ongoingOrders = [
  //   OrderModel(title: 'Pizza Hut', price: '\$35.25', items: '03 Items', orderNumber: '#162432', status: 'Ongoing',isTrack: true),
  //   OrderModel(title: 'McDonald', price: '\$40.15', items: '01 Item', orderNumber: '#242432', status: 'Ongoing',isTrack: true),
  //   OrderModel(title: 'Starbucks', price: '\$10.20', items: '01 Item', orderNumber: '#240112', status: 'Ongoing',isTrack: true),
  // ];

  // final List<OrderModel> historyOrders = [
  //   OrderModel(title: 'Pizza Hut', price: '\$35.25', items: '03 Items', orderNumber: '#162432', status: 'Completed',isTrack: true),
  //   OrderModel(title: 'McDonald', price: '\$40.15', items: '01 Item', orderNumber: '#242432', status: 'Completed',isTrack: true),
  //   OrderModel(title: 'Starbucks', price: '\$10.20', items: '01 Item', orderNumber: '#240112', status: 'Canceled',isTrack: true),
  // ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DrawerCubit,DrawerStates>(
      listener: (context, state) {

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
                    Text('My Orders',style: AppTextStyles.searchTextStyle,),

                  ],
                ), context: context,
                bottom:TabBar(
                  controller: _tabController,
                  indicatorColor:AppColor.primaryColor,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: AppColor.primaryColor,
                  unselectedLabelColor: Colors.grey,
                  tabs: [
                    Tab(text: 'Ongoing'),
                    Tab(text: 'History'),
                  ],
                ) ,
                leadingWidget: Builder(

                    builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                      Navigator.pop(context);
                    },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                      Navigator.pop(context);

                    },):Text("")
                ),
                visibleRight: false),

            body: AnimatedSwitcher(
              duration: Duration(milliseconds: 300),
              child: TabBarView(
                controller: _tabController,
                children: [
                  buildMYOrdersList(DrawerCubit.get(context).orderGoing,context ,isOngoing: true),
                    buildMYDeliveryList( DrawerCubit.get(context).orderdelivery,context, isOngoing: false),
                ],
              ),
            ),
          ),
          if (state is GetOrderGoingLoadStateStates)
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
