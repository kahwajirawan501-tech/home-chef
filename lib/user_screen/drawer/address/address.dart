
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/chef/Home/cubit.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_address_component.dart';
import 'package:home_chef/user_screen/component/build_menu_section_component.dart';
import 'package:home_chef/user_screen/drawer/address/add_new_address.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';

class MyAddress extends StatefulWidget {
  const MyAddress({super.key});

  @override
  State<MyAddress> createState() => _MyAddressState();
}

class _MyAddressState extends State<MyAddress> {

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DrawerCubit,DrawerStates>(
      listener: (context, state) {
        if(state is DeleteAddressSucssessfullStateStates){

          DrawerCubit.get(context).getAddressForUserBYId();
        }
        if(state is DeleteAddressErrorStateStates){
          showToast(text: state.message, state: ToastStates.SUCCESS);
        }
        if(state is GetAddressErrorStateStates){
          showToast(text: state.message, state: ToastStates.SUCCESS);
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
                    Text("My Address".tr,style: AppTextStyles.searchTextStyle,),

                  ],
                ), context: context,
                leadingWidget: Builder(

                    builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                      Navigator.pop(context);
                    },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                      Navigator.pop(context);

                    },):Text("")
                ),
                visibleRight: false),
            body: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 24.0.w),
              child: Stack(
                children: [
                  Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ListView.separated(

                            itemCount:DrawerCubit.get(context).address.length,
                            itemBuilder: (context, index) =>buildMenuSection(
                                items:[ buildMenuItemAddress(address: DrawerCubit.get(context).address[index],context: context
                            )]),
                            separatorBuilder: (context, index) =>SizedBox(height: 4.h,) ,
                          ),
                        ),

                      ]

                  ),

                ],
              ),

            ),
            bottomNavigationBar:((CacheHelper.getData(key: "role")
                =="delivery") &&
                (DrawerCubit.get(context).address.length==0))
          ?   Padding(
              padding: const EdgeInsets.all(16.0),
              child: button(onPressed: () {

                navigateTo(widget: AddNewAddress(),context: context);

              }, text: "Add new address".tr),
            ):((CacheHelper.getData(key: "role")=="chef") &&
                (HomeChefSalesCubit.get(context).address.length==0))?Padding(
              padding: const EdgeInsets.all(16.0),
              child: button(onPressed: () {

                navigateTo(widget: AddNewAddress(),context: context);

              }, text: "Add new address".tr),
            ):
            (CacheHelper.getData(key: "role")=="user")?Padding(
              padding: const EdgeInsets.all(16.0),
              child: button(onPressed: () {

                navigateTo(widget: AddNewAddress(),context: context);

              }, text: "Add new address".tr),
            ):SizedBox(),
          ),
          if (state is GetAddressLoadStateStates||state is DeleteAddressLoadStateStates)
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


