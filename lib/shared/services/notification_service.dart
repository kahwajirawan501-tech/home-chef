import 'dart:convert';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:home_chef/Model/notification_model.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';

import '../network/remote/dio_helper.dart';

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initNotifications() async {
    // طلب صلاحيات الإشعار (مطلوبة من Android 13 أو iOS)
    await _messaging.requestPermission();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("notification");


      _handleForegroundNotification(message);

    });


    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {//عند الضغط على الاشعارات
      // مثلاً توجه المستخدم لشاشة تفاصيل الطلب أو شاشة معينة
      String? orderId = message.data['orderId'];
      if (orderId != null) {

       // Navigator.of(context).pushNamed('/orderDetails', arguments: orderId);
      }
    });
  }
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  void setupFlutterNotifications() {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'default_channel', // يجب أن يطابق ما في manifest
      'Default Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    const initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);

    flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }
  void _handleForegroundNotification(RemoteMessage message) {
    final data = message.data;

    String title = data['title'] ?? 'إشعار جديد';
    String body = data['body'] ?? '';
     String? role;
    final String? userInfoJson = data['userInfo'];
    if (userInfoJson != null) {
      final Map<String, dynamic> userInfo = jsonDecode(userInfoJson);
      print(userInfo['fullName']); // Nourr Na
      print(userInfo['role']);
       role = userInfo['role'];
      // chef
    }    AndroidNotificationDetails androidDetails;

    if (role == 'chef') {


      androidDetails = AndroidNotificationDetails(
        'default_channel',
        'Chef Notifications',
        channelDescription: 'تنبيهات الشيف حول الطلبات الجديدة',
        styleInformation: BigTextStyleInformation(body),
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );
    }
    else if (role == 'user') {


      androidDetails = AndroidNotificationDetails(
        'default_channel',
        'User Notifications',
        channelDescription: 'تنبيهات المستخدمين حول حالة الطلب',
        styleInformation: BigTextStyleInformation(body),
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );
    }
    else if (role == 'delivery') {

      androidDetails = AndroidNotificationDetails(
        'default_channel',
        'Delivery Notifications',
        channelDescription: 'تنبيهات المندوب',
        styleInformation: BigTextStyleInformation(body),
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );
    }
    else {
      androidDetails = AndroidNotificationDetails(
        'default_channel',
        'Default Notifications',
        channelDescription: 'القناة العامة للإشعارات',
        styleInformation: BigTextStyleInformation(body),
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );
    }

    flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      NotificationDetails(android: androidDetails),
    );
  }

  // التعامل مع الإشعار في وضعForeground
  // void _handleForegroundNotification(RemoteMessage message) {
  //   final data = message.notification;
  //   if (data!.isNotEmpty) {
  //     final String? title = data['title'];
  //     final String? body = data['body'];
  //     final String? role = data['role'];
  //
  //     AndroidNotificationDetails androidDetails;
  //
  //     if (role == 'chef') {
  //       androidDetails = AndroidNotificationDetails(
  //         'default_channel',
  //         'Chef Notifications',
  //         channelDescription: 'تنبيهات الشيف حول الطلبات الجديدة',
  //         styleInformation: BigTextStyleInformation(body ?? ''),
  //         importance: Importance.max,
  //         priority: Priority.high,
  //         icon: '@mipmap/ic_launcher',
  //       );
  //     } else if (role == 'user') {
  //       androidDetails = AndroidNotificationDetails(
  //         'default_channel',
  //         'User Notifications',
  //         channelDescription: 'تنبيهات المستخدمين حول حالة الطلب',
  //         styleInformation: BigTextStyleInformation(body ?? ''),
  //         importance: Importance.max,
  //         priority: Priority.high,
  //         icon: '@mipmap/ic_launcher',
  //       );
  //     } else if (role == 'delivery') {
  //       androidDetails = AndroidNotificationDetails(
  //         'default_channel',
  //         'Delivery Notifications',
  //         channelDescription: 'تنبيهات المندوب',
  //         styleInformation: BigTextStyleInformation(body ?? ''),
  //         importance: Importance.max,
  //         priority: Priority.high,
  //         icon: '@mipmap/ic_launcher',
  //       );
  //     } else {
  //       androidDetails = AndroidNotificationDetails(
  //         'default_channel',
  //         'Default Notifications',
  //         channelDescription: 'القناة العامة للإشعارات',
  //         styleInformation: BigTextStyleInformation(body ?? ''),
  //         importance: Importance.max,
  //         priority: Priority.high,
  //         icon: '@mipmap/ic_launcher',
  //       );
  //     }
  //
  //     flutterLocalNotificationsPlugin.show(
  //       message.hashCode,
  //       title,
  //       body,
  //       NotificationDetails(android: androidDetails),
  //     );
  //   }
  // }
  //



  void saveNotificationToLocal(RemoteMessage message) {
    final box = Hive.box<NotificationModel>('notificationsBox');

    final model = NotificationModel(
      title: message.notification?.title ?? 'بدون عنوان',
      body: message.notification?.body ?? 'بدون محتوى',
      role: message.data['role'] ?? 'unknown',
      timestamp: DateTime.now().toIso8601String(),
      data: Map<String, dynamic>.from(message.data),
    );

    box.add(model);
  }



}
//chef
//{
//   "to": "FCM_TOKEN",
//   "data": {
//     "role": "chef",
//     "userName": "أحمد محمد",
//     "items": [
//       { "name": "كبسة", "quantity": 2, "note": "بدون صوص" },
//       { "name": "مندي", "quantity": 1, "note": "حار جداً" }
//     ]
//   },
//   "notification": {
//     "title": "طلب جديد من أحمد محمد",
//     "body": "يوجد طلب يحتوي على 3 وجبات"
//   }
// }

// user

//{
//   "to": "USER_FCM_TOKEN",
//   "data": {
//     "role": "user",
//     "orderId": "12345",
//     "chefName": "الشيف محمد",
//     "status": "accepted" // أو "rejected"
//   },
//   "notification": {
//     "title": "تم قبول طلبك",
//     "body": "الشيف محمد قبل طلبك بنجاح."
//   }
// }

//{
//   "to": "USER_FCM_TOKEN",
//   "data": {
//     "role": "user",
//     "orderId": "12345",
//     "chefName": "الشيف محمد",
//     "status": "rejected"
//   },
//   "notification": {
//     "title": "تم رفض طلبك",
//     "body": "الشيف محمد رفض طلبك، نأسف للإزعاج."
//   }
// }


//delivery
//{
//   "to": "DELIVERY_FCM_TOKEN",
//   "data": {
//     "role": "delivery",
//     "orderId": "12345",
//     "deliveryAddress": "شارع الملك، الرياض",
//     "chefName": "الشيف محمد",
//     "deliveryTime": "2025-05-22 14:30"
//   },
//   "notification": {
//     "title": "طلب جديد للتوصيل",
//     "body": "توصيل من الشيف محمد إلى شارع الملك، الرياض في 14:30"
//   }
// }