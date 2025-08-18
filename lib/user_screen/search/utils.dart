import 'package:get/get.dart';

const String kMeal = 'meal';
const String kChef = 'chef';

final List<String> typeKeys = [kMeal, kChef];

String typeLabel(String key) {
  switch (key) {
    case kChef: return 'chef'.tr;
    case kMeal:
    default:    return 'meal'.tr;
  }
}
