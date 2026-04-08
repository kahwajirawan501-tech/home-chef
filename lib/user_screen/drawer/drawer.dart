import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/chef/chef_deposit/DepositReceiversAdd.dart';
import 'package:home_chef/chef_p/deposit_receivers.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/chef_submit.dart';
import 'package:home_chef/signin_login/login_screen.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/splash_screen/cubit/states.dart';
import 'package:home_chef/user_screen/component/build_menu_section_component.dart';
import 'package:home_chef/user_screen/drawer/address/address.dart';
import 'package:home_chef/user_screen/drawer/categories/category.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/notificatio/notificatio_screen.dart';
import 'package:home_chef/user_screen/drawer/personal_info/profile.dart';
import 'package:home_chef/user_screen/drawer/setting/setting.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';

import '../../shared/network/local/cache_helper.dart' show CacheHelper;

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String role=CacheHelper.getData(key: "role")??" ";
    return BlocConsumer<SplashCubit,SplashStates>(
      listener: (context, state) {
        if(state is UserInformationByIdErrorState){
          showToast(text: state.message, state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) =>  Stack(
        children: [
          Drawer(
            backgroundColor: AppColor.backgroundColor,
            width: 300.w,
            child: SafeArea(
              child: Column(
                children: [
                  // Profile Section
                  Visibility(
              visible:role=="user"||role=="chef"||role=="delivery",
                    child: Padding(
                      padding:  EdgeInsets.symmetric(vertical: 40.h,horizontal: 16.w),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 40.r,
                                    backgroundImage: imageProfile!=null?NetworkImage(api+imageProfile!) :AssetImage(imageCopy), // صورتك هنا
                                  ),
                                  SizedBox(width: 16.w),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 10.h),
                                        Text(
                                          CacheHelper.getData(key: "fullName")??"",

                                          style: TextStyle(fontSize: 18.spMin, fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(height: 5.h),
                                        Text(
                                           CacheHelper.getData(key: "email")??"",
                                          style: TextStyle(fontSize: 14.spMin, color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              if (state is UserInformationByIdLoadingState)
                                Container(
                                  color: Colors.black.withOpacity(0.3),
                                  child: Center(
                                    child: CircularProgressIndicator(color: AppColor.primaryColor,),
                                  ),
                                ),
                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                  Visibility(
                      visible:role!="user"&&role!="chef"&&role!="delivery",

                      child: SizedBox(height: 32.h,)),
                  // Options Section
                  Expanded(

                    child: ListView(

                      padding:  EdgeInsets.symmetric(horizontal: 16.w),

                      children: [
                        buildMenuSection(items: [

                          Visibility(
                            visible:role=="user"||role=="chef"||role=="delivery" ,
                            child: buildMenuItem(image: "assets/images/personalInfo.png",title:  "Personal Info".tr,onTap: () {
                              navigateTo(context: context,widget: ProfileScreen());
                            },isSubtitle: false,isTrailing: true,subtitle: ""),

                          ), // profile

                          Visibility(
                              visible:role=="user"||role=="chef"||role=="delivery",
                            child: buildMenuItem(image: "assets/images/addresses.png",title: "Addresses".tr, onTap: () {
                              navigateTo(context: context,widget: MyAddress(),);
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//address

                          Visibility(
                            visible:role=="chef",
                            child: buildMenuItem(image: "assets/images/user.png",title: "Add deposit".tr, onTap: () {
                              navigateTo(context: context,widget: DepositReceiversScreen(),);
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//deposit

                          Visibility(
                            visible:role=="user",
                            child: buildMenuItem(image: "assets/images/user.png",title:"Submit the chef".tr,onTap: () {
                              navigateTo(context: context,widget: ChefSubmitScreen());
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//submit

                          Visibility(
                            visible:role!="user"&&role!="chef"&&role!="delivery",
                            child: buildMenuItem(image: "assets/images/user.png",title:"Login".tr,onTap: () {
                              navigateTo(context: context,widget: LoginScreen());
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//login
                        ]),

                        SizedBox(height: 16.h),
                        buildMenuSection(items: [

                          Visibility(
                            visible:role=="user",
                            child: buildMenuItem(image: "assets/images/cart.png",title:"MyOrder".tr,onTap:  () {
                              DrawerCubit.get(context).getOrderGoing();

                              navigateTo(context: context,widget: MyOrdersScreen());
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//cart
                          Visibility(
                            visible:role=="chef",
                            child: buildMenuItem(image: "assets/images/user.png",title: "Category".tr, onTap: () {
                              navigateTo(context: context,widget: CategoryManagerScreen(),);
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//categories
                          Visibility(
                            visible:role=="chef",
                            child: buildMenuItem(image: "assets/images/user.png",title: "Deposit funds".tr, onTap: () {
                              navigateTo(context: context,widget: DepositSettingsScreen(),);
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),

                          Visibility(
                            visible:role=="user"||role=="chef"||role=="delivery",
                            child: buildMenuItem(image: "assets/images/notification.png",title:  "Notifications".tr,onTap:() {
                              navigateTo(widget: NotificationScreen(),context: context);
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//notification
                        ]),

                        SizedBox(height: 16.h),

                        buildMenuSection(items: [

                          // Visibility(
                          //   visible:role=="chef",
                          //   child: buildMenuItem(image: "assets/images/user.png",title:  "User Reviews".tr,onTap: () {},
                          //       isSubtitle: false,isTrailing: true,subtitle: ""),
                          // ),//user rivew

                          Visibility(
                            visible:role=="user"||role=="chef"||role=="delivery",
                            child: buildMenuItem(image: "assets/images/setting.png", title: "Setting".tr, onTap: () {
                              navigateTo(context: context,widget: Setting());
                            },isSubtitle: false,isTrailing: true,subtitle: ""),
                          ),//setting

                        ]),
                        SizedBox(height: 16.h),
                        buildMenuSection(items: [
                          Visibility(
                              visible:role=="user"||role=="chef"||role=="delivery",
                              child: buildMenuItem(image: "assets/images/logOut.png",
                                  title: "Log Out".tr, onTap: () async {
                                  SplashCubit.get(context).logOut(context);

                                         },isSubtitle: false,isTrailing: true,subtitle: "")),//logout
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (state is LogoutLoadingState)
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
