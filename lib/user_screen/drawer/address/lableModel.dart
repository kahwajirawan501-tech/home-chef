import 'package:get/get.dart';

const String kHome = 'home';
const String kWork = 'work';
const String kOther = 'other';

final List<String> typeKeys = [kHome, kWork,kOther];

String typeLabel(String key) {
  switch (key) {
    case kHome: return 'home'.tr;
    case kOther:return 'other'.tr;
    case kWork:
    default:    return 'work'.tr;
  }
}
