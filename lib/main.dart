import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:home_chef/Model/notification_model.dart';
import 'package:home_chef/chef_p/cubit/cubit.dart';
import 'package:home_chef/chef_p/deposit_receivers.dart';
import 'package:home_chef/delivery/cubit/cubit.dart';
import 'package:home_chef/delivery/home_delivery.dart';
import 'package:home_chef/map.dart';
import 'package:home_chef/onbording_screen/Onboarding_01_screen.dart';
import 'package:home_chef/shared/network/connectivity_cubit/cubit.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/local/local.dart';
import 'package:home_chef/shared/network/local/local_controller.dart' show MyLocalController;
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/shared/services/notification_service.dart' show NotificationService;
import 'package:home_chef/signin_login/cubit_chef/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/forgot_password_screen.dart';
import 'package:home_chef/signin_login/login_screen.dart';
import 'package:home_chef/signin_login/sign_in_screen.dart';
import 'package:home_chef/signin_login/verification_screen.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/splash_screen/splashScreen.dart';
import 'package:home_chef/user_screen/cart/cartForDepositInHome.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/chef_view/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/address/add_new_address.dart';
import 'package:home_chef/user_screen/drawer/address/address.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/notificatio/notificatio_screen.dart';
import 'package:home_chef/user_screen/drawer/personal_info/edit_profile.dart';
import 'package:home_chef/user_screen/drawer/setting/cubit/cubit.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/home/cubit/cubit.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';
import 'package:home_chef/user_screen/location/location_access.dart';
import 'package:home_chef/user_screen/my_orders/my_order.dart';
import 'package:home_chef/user_screen/rating/rating.dart';
import 'package:home_chef/user_screen/search/cubit/cubit.dart';
import 'package:home_chef/user_screen/search/searchItemD.dart';
import 'package:home_chef/user_screen/search/search_screen.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/cubit.dart';
import 'package:home_chef/user_screen/tracking_order/tracking.dart';

/// لمعالجة الرسائل في الخلفية (عندما يكون التطبيق بالخلفية أو مغلق)
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('📩 رسالة في الخلفية أو التطبيق مغلق: ${message.messageId}');
}

void main() async {

  // await initializeDateFormatting('en_US', null);
  DioHelper.init();
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  await Hive.initFlutter();
  Hive.registerAdapter(NotificationModelAdapter());

  await Hive.openBox<NotificationModel>('notificationsBox');
  // Get.lazyPut<MyLocalController>(() => MyLocalController());
 await Firebase.initializeApp();

  NotificationService().setupFlutterNotifications(); // 👈 تهيئة قناة الإشعار
  await NotificationService().initNotifications();   // 👈 تهيئة FCM
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
//languges
 // await initializeDateFormatting('en_US', null.toString());
 // Get.lazyPut<MyLocalController>(() => MyLocalController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override

  Widget build(BuildContext context) {

    //languges
    // MyLocalController controller = MyLocalController();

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
          BlocProvider(

            create:(context) =>ChefCubit(),


          ),
          BlocProvider(

            create:(context) =>SplashCubit()..getCategories(),


          ),
          BlocProvider(

            create:(context) =>HomeCubit(),


          ),
          BlocProvider(

            create:(context) =>DrawerCubit()..getNotificationForUserBYId()..getAddressForUserBYId(),


          ),
          BlocProvider(

            create:(context) =>ChefViewCubit(),


          ),
          BlocProvider(

            create:(context) =>SearchCubit(),


          ),
          BlocProvider(

            create:(context) =>ConnectivityCubit(),


          ),
          BlocProvider(

            create:(context) =>CartCubit(),


          ),
          BlocProvider(

            create:(context) =>SettingCubit(),


          ),
          BlocProvider(

            create:(context) =>DepositReceiversCubit(),


          ),
          BlocProvider(

            create:(context) =>DeliveryCubit()..getAcceptOrderForDelivery(idDelivery:CacheHelper.getData(key: "role"))
      ..getPendingOrderForDelivery(),


          ),
        ],

        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
        //  fallbackLocale: Locale('en', 'US'),
          locale:Locale('en'),
        //  translations: MyLocal(),
          home: SplashScreen(),
        ),
      );

    }
    );
  }
}


