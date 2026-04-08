import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_button_component.dart';
import 'package:home_chef/user_screen/component/build_my_History.dart';
import 'package:home_chef/user_screen/component/cart_item_component.dart';
import 'package:home_chef/user_screen/component/myorder_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';



class MyOrdersScreen extends StatefulWidget {
  @override
  _MyOrdersScreenState createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;



  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    DrawerCubit.get(context).getHistory();
    DrawerCubit.get(context).getOrderGoing();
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
        if(state is DeletedOrderUserSucssessfullStateStates){
          DrawerCubit.get(context).getHistory();

        }
        if(state is GetOrderGoingErrorStateStates){
          showToast(text: state.message, state: ToastStates.SUCCESS);
        }
        if(state is GetOrderHistoryErrorStateStates){
          showToast(text: state.message, state: ToastStates.SUCCESS);
        }
        if(state is DeletedOrderUserErrorStateStates){
          showToast(text: state.massege, state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) => Scaffold(
        backgroundColor: AppColor.backgroundColor,

        appBar: appbar(
            orientation: orientation,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("My Orders".tr,style: AppTextStyles.searchTextStyle,),

              ],
            ), context: context,
            bottom:TabBar(
              controller: _tabController,
              indicatorColor:AppColor.primaryColor,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColor.primaryColor,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: "Ongoing".tr),
                Tab(text: "History".tr),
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
              ConditionalBuilder(
                  condition: state is! GetOrderGoingLoadStateStates,
                  builder:(context) => DrawerCubit.get(context).orderGoing.isNotEmpty?

                  RefreshIndicator(
                      color: AppColor.primaryColor,
                      onRefresh: () async {
                        // استدعاء الدالة عند السحب للأسفل
                        await  DrawerCubit.get(context).getOrderGoing();
                        ;
                      },    child: buildMYOrdersList(DrawerCubit.get(context).orderGoing,context ,isOngoing: true)):
                  Center(child: Text(" not order ".tr),)
                  , fallback:(context) =>
                  Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),)),
              ConditionalBuilder(
                  condition: state is! GetOrderHistoryLoadStateStates,
                  builder:(context) => DrawerCubit.get(context).historyOrder.isNotEmpty?

                  RefreshIndicator(
    color: AppColor.primaryColor,
    onRefresh: () async {
    // استدعاء الدالة عند السحب للأسفل
    await  DrawerCubit.get(context).getHistory();
    ; },
                      child: buildMyHistoryList(DrawerCubit.get(context).historyOrder,context )):
                  Center(child: Text(" not order ".tr),)
                  , fallback:(context) =>
                  Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),)),
                    ],
          ),
        ),
      ),

    );
  }



}
