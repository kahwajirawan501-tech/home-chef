import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:home_chef/onbording_screen/Onboarding_01_screen.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/forgot_password_screen.dart';
import 'package:home_chef/signin_login/login_screen.dart';
import 'package:home_chef/signin_login/sign_in_screen.dart';
import 'package:home_chef/signin_login/verification_screen.dart';
import 'package:home_chef/splash_screen/splashScreen.dart';
import 'package:home_chef/user_screen/location_access_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override

  Widget build(BuildContext context) {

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
        home: LocationAccess(),
      ),
    );
  }
}


