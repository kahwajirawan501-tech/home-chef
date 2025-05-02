import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/onbording_screen/Onboarding_01_screen.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/forgot_password_screen.dart';
import 'package:home_chef/signin_login/login_screen.dart';
import 'package:home_chef/signin_login/sign_in_screen.dart';
import 'package:home_chef/signin_login/verification_screen.dart';
import 'package:home_chef/splash_screen/splashScreen.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/drawer/address/add_new_address.dart';
import 'package:home_chef/user_screen/drawer/address/address.dart';
import 'package:home_chef/user_screen/drawer/personal_info/edit_profile.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';
import 'package:home_chef/user_screen/location/location_access_screen.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';
import 'package:home_chef/user_screen/search/searchItemD.dart';
import 'package:home_chef/user_screen/search/search_screen.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override

  Widget build(BuildContext context) {

    return ScreenUtilInit(
        designSize: Size(400, 812),
      minTextAdapt: true,
      splitScreenMode: true,
    builder: (context, child) {
      return MultiBlocProvider(
        providers: [
          BlocProvider(

            create:(context) =>LoginCubit(),


          ),
          BlocProvider(

            create:(context) =>SignInCubit(),


          ),
        ],

        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,

          locale: Locale("en"),

          home: HomeScreen1(),
        ),
      );

    }
    );
  }
}


