import 'package:get/get.dart';

const String kWith_delivery = 'with_delivery';
const String kWithout_delivery = 'without_delivery';

final List<String> typeKeys = [kWith_delivery, kWithout_delivery];

String typeLabel(String key) {
  switch (key) {
    case kWith_delivery: return 'With_delivery'.tr;
    case kWithout_delivery:
    default:    return 'Without_delivery'.tr;
  }
}

const String kDirect = 'Direct';
const String kScheduled = 'Scheduled';

final List<String> typeKeysState = [kDirect, kScheduled];

String typeLabelState(String key) {
  switch (key) {
    case kDirect: return 'Direct'.tr;
    case kScheduled:
    default:    return 'Scheduled'.tr;
  }
}


