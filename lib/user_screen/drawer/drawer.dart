import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:home_chef/user_screen/drawer/notificatio/notificatio_screen.dart';
import 'package:home_chef/user_screen/drawer/personal_info/profile.dart';
import 'package:home_chef/user_screen/drawer/setting/setting.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';

import '../../shared/network/local/cache_helper.dart' show CacheHelper;

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SplashCubit,SplashStates>(
      listener: (context, state) {

      },
      builder: (context, state) =>  Drawer(
        backgroundColor: AppColor.backgroundColor,
        width: 300.w,
        child: SafeArea(
          child: Column(
            children: [
              // Profile Section
              Padding(
                padding:  EdgeInsets.symmetric(vertical: 50.h,horizontal: 16.w),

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

              // Options Section
              Expanded(

                child: ListView(

                  padding:  EdgeInsets.symmetric(horizontal: 16.w),

                  children: [
                    buildMenuSection(items: [

                      buildMenuItem(image: "assets/images/personalInfo.png",title:  "Personal Info",onTap: () {
                        navigateTo(context: context,widget: ProfileScreen());
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                      buildMenuItem(image: "assets/images/addresses.png",title: "Addresses", onTap: () {
                        navigateTo(context: context,widget: MyAddress(),);
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                      buildMenuItem(image: "assets/images/user.png",title:"Submit the chef",onTap: () {
                        navigateTo(context: context,widget: ChefSubmitScreen());
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                      buildMenuItem(image: "assets/images/user.png",title:"Login",onTap: () {
                        navigateTo(context: context,widget: LoginScreen());
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                    ]),

                    SizedBox(height: 16.h),
                    buildMenuSection(items: [
                      buildMenuItem(image: "assets/images/cart.png",title:"MyOrder",onTap:  () {
                        navigateTo(context: context,widget: MyOrdersScreen());
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                      buildMenuItem(image: "assets/images/favourite.png",title:"Favourite", onTap: () {},isSubtitle: false,isTrailing: true,subtitle: ""),
                      buildMenuItem(image: "assets/images/notification.png",title:  "Notifications",onTap:() {
                        navigateTo(widget: NotificationScreen(),context: context);
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                    ]),
                    SizedBox(height: 16.h),
                    buildMenuSection(items: [
                      buildMenuItem(image: "assets/images/user.png",title:  "User Reviews",onTap: () {},isSubtitle: false,isTrailing: true,subtitle: ""),
                      buildMenuItem(image: "assets/images/setting.png", title: "Settings", onTap: () {
                        navigateTo(context: context,widget: Setting());
                      },isSubtitle: false,isTrailing: true,subtitle: ""),
                    ]),
                    SizedBox(height: 16.h),
                    buildMenuSection(items: [
                      buildMenuItem(image: "assets/images/logOut.png", title: "Log Out", onTap: () {},isSubtitle: false,isTrailing: true,subtitle: ""),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


}
