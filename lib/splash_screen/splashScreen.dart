
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/chef/Home/CustomBottomNav.dart';
import 'package:home_chef/chef/Home/HomeScreen.dart';
import 'package:home_chef/delivery/home_delivery.dart';
import 'package:home_chef/onbording_screen/Onboarding_01_screen.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/signin_login/login_screen.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/splash_screen/cubit/states.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 1. طلب صلاحية الإشعارات (مهم لأجهزة iOS)
    FirebaseMessaging.instance.requestPermission();

    // 2. استدعاء الحصول على FCM Token
    FirebaseMessaging.instance.getToken().then((token) {
      print('FCM Token: $token');
      if (token != null) {
        // 3. إرسال التوكن إلى السيرفر عبر Cubit
        context.read<SplashCubit>().updateFcmToken(token);
      }
    });

    // تأخير لثانيتين ثم التحقق من حالة المستخدم
    Future.delayed(Duration(seconds:3), () {
      bool onBoardingDone =CacheHelper.getData(key: 'onBoardingDone') ?? false; //CacheHelper.getData(key: 'onBoardingDone') ?? false;

      if (!onBoardingDone) {
        CacheHelper.saveData(key: "onBoardingDone", value: true);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => OnboardingScreen()),
        );
      } else {
        if (CacheHelper.getData(key: "accessToken")!=null){
          if(CacheHelper.getData(key: "role")!=null&&CacheHelper.getData(key: "id")!=null){
            SplashCubit.get(context).getInformationUserById(idChef: CacheHelper.getData(key: "id"),
                role: CacheHelper.getData(key: "role"));
            if(CacheHelper.getData(key: "role")=="user"){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen1()),
              );
            }
            else if(CacheHelper.getData(key: "role")=="delivery"){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => DeliveryHomeScreen()),
              );
            }   else if(CacheHelper.getData(key: "role")=="chef"){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) =>CustomBottomNav()),

              );
            }
          }
        }else{
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomeScreen1()),
          );
        }

      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SplashCubit,SplashStates>(
      listener: (context, state) {

      },
      builder: (context, state) => Scaffold(
        backgroundColor:AppColor.backgroundColor,
        body: Stack(
          children: [
            Positioned(
              top: 30.h,
              left: 1.w,
              child: Image.asset('assets/images/Ellipseblack.png', ),

            ),

            // الشعاع السفلي البرتقالي
            Positioned(
              bottom: -10.h,
              right: 2.w,
              child: Image.asset('assets/images/EllipseOrange.png', ),
            ),

            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/logo.png', //
                    width: 200,
                    height: 200,
                  ),

                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}

//    String? userToken =CacheHelper.getData(key: 'token'); //CacheHelper.getData(key: 'token'); //
//else if (userToken == null) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => LoginScreen()),
//         );
//       }