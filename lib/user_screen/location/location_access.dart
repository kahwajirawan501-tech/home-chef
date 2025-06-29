import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

Location location = Location();

Future<LatLng?> getUserLocation() async {
  bool serviceEnabled = await location.serviceEnabled();
  if (!serviceEnabled) {
    serviceEnabled = await location.requestService();
    if (!serviceEnabled) return null;
  }

  PermissionStatus permissionGranted = await location.hasPermission();
  if (permissionGranted == PermissionStatus.denied) {
    permissionGranted = await location.requestPermission();
    if (permissionGranted != PermissionStatus.granted) return null;
  }

  LocationData locationData = await location.getLocation();
  return LatLng(locationData.latitude!, locationData.longitude!);
}
//void sendUserLocation() async {
//   LatLng? currentLocation = await getUserLocation();
//   if (currentLocation != null) {
//     print("User location: ${currentLocation.latitude}, ${currentLocation.longitude}");
//
//     // هنا ترسل الموقع للسيرفر مع باقي بيانات الطلب، مثلا:
//     // DioHelper.postData(url: 'send_location', data: {
//     //   'userId': userId,
//     //   'latitude': currentLocation.latitude,
//     //   'longitude': currentLocation.longitude,
//     // });
//   } else {
//     print("تعذر الحصول على موقع المستخدم.");
//   }
// }