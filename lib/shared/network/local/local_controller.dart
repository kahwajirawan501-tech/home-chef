import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'cache_helper.dart';

class MyLocalController extends GetxController {
  late Locale intiallang;

  @override
  void onInit() {
    super.onInit();
    String? langCode = CacheHelper.getData(key: "lang");
    if (langCode != null) {
      intiallang = Locale(langCode);
    } else {
      intiallang = Get.deviceLocale ?? const Locale('en');
      CacheHelper.saveData(key: "lang", value: intiallang.languageCode);
    }
  }

  void changeLang(String code) {
    Locale locale = Locale(code);
    CacheHelper.saveData(key: "lang", value: code);
    Get.updateLocale(locale);
  }
}
