import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/user_screen/tracking_order/cubit/states.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class LocationCubit extends Cubit<LocationStates> {
  final String role; // delivery أو user أو chef
  final String userId;
  final String requestId;
  final LatLng userLocation; // موقع التوصيل للطلب (ثابت)
  StreamSubscription<LocationData>? locationSubscription;
  bool isDeliveryLocationAvailable = false;
  Timer? deliveryLocationTimeoutTimer;
  String ?deliveryMethod;

  LocationCubit({
    required this.role,
    required this.userId,
    required this.requestId,
    required this.userLocation,
    required this.deliveryMethod
  }) : super(LocationInitialStateStates()) {
    connectSocket();
    updateUserMarker(userLocation); // تثبيت موقع المستخدم

    if (CacheHelper.getData(key: "role")== 'delivery'&&deliveryMethod=="with_delivery") {
      getCurrentLocation(); // تتبع موقع الدليفري فقط إذا هو الدليفري
    }
    if(role=="chef"&&deliveryMethod=="without_delivery"){
      getCurrentLocation(); // تتبع موقع الدليفري فقط إذا هو الدليفري

    }
  }

  static LocationCubit get(context) => BlocProvider.of(context);

  IO.Socket? socket;
  GoogleMapController? mapController;
  LocationData? currentLocation;
  final Location location = Location();

  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  // لتثبيت موقع المستخدم (ثابت) بعلامة حمراء
  void updateUserMarker(LatLng pos) {
    markers.removeWhere((m) => m.markerId.value == 'user_location');
    markers.add(
      Marker(
        markerId: MarkerId('user_location'),
        position: pos,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(title: 'Order location'),
      ),
    );
    updatePolyline();
    emit(LocationUpdatedState());
  }

  // لتحديث موقع الدليفري بعلامة زرقاء

  void updateDeliveryMarker(LatLng pos) {
    if (pos.latitude == 0.0 && pos.longitude == 0.0) return; // Ignore bad data

    markers.removeWhere((m) => m.markerId.value == 'delivery_person');
    markers.add(
      Marker(
        markerId: MarkerId('delivery_person'),
        position: pos,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: InfoWindow(title: 'Delivery Person'),
      ),
    );
    updatePolyline();
    emit(LocationUpdatedState());
  }

  // تحديث الخط (Polyline) بين المستخدم والدليفري
  Future<void> updatePolyline() async {
    final hasUserMarker = markers.any((m) => m.markerId.value == 'user_location');
    final hasDeliveryMarker = markers.any((m) => m.markerId.value == 'delivery_person');

    if (hasUserMarker && hasDeliveryMarker) {
      final userMarker = markers.firstWhere((m) => m.markerId.value == 'user_location');
      final deliveryMarker = markers.firstWhere((m) => m.markerId.value == 'delivery_person');

      double distance = calculateDistance(userMarker.position, deliveryMarker.position);

      polylines.clear();

      if (distance > 50) {
        // جرب تجيب المسار من Google Directions
        final points = await getRouteCoordinates(
          deliveryMarker.position,
          userMarker.position,
        );

        if (points.isNotEmpty) {
          polylines.add(Polyline(
            polylineId: PolylineId('route'),
            points: points,

            color: Colors.blue,
            width: 4,
          ));
        } else {
          // fallback: ارسم خط مستقيم
          polylines.add(Polyline(
            polylineId: PolylineId('direct_route'),
            points: [deliveryMarker.position, userMarker.position],
            color: Colors.red,
            width: 3,
            patterns: [PatternItem.dash(10), PatternItem.gap(5)],
          ));
        }
      } else {
        // المسافة صغيرة جدًا، ارسم خط مباشر
        polylines.add(Polyline(
          polylineId: PolylineId('short_direct_route'),
          points: [deliveryMarker.position, userMarker.position],
          color: AppColor.primaryColor,
          width: 3,
        ));
      }

      emit(LocationUpdatedState());
    }
  }



  void getCurrentLocation() async {
    try {
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) return;
      }

      PermissionStatus permissionGranted = await location.hasPermission();
      if (permissionGranted == PermissionStatus.denied) {
        permissionGranted = await location.requestPermission();
        if (permissionGranted != PermissionStatus.granted) return;
      }

      currentLocation = await location.getLocation();

      // ❌ لا تستدعي updateDeliveryMarker هنا إطلاقًا

      // فقط أرسل الموقع للسيرفر
      sendLocation(currentLocation!);

      // استمع للتغيرات وابعث الموقع فقط
      locationSubscription = location.onLocationChanged.listen((newLocation) {
        if (newLocation.latitude != null && newLocation.longitude != null) {
          currentLocation = newLocation;

          final deliveryPos = LatLng(newLocation.latitude!, newLocation.longitude!);

          // ❌ لا تعرض marker
          sendLocation(newLocation);

          mapController?.animateCamera(CameraUpdate.newLatLng(deliveryPos));
        }
      });
    } catch (e) {
      print("Error in location stream: $e");
    }
  }

  // إرسال موقع الدليفري للسيرفر عبر Socket.io
  void sendLocation(LocationData location) {
    if (socket != null && socket!.connected && ((CacheHelper.getData(key: "role")== 'delivery'&&deliveryMethod=="with_delivery")||(role=="chef"&&deliveryMethod=="without_delivery"))) {
      socket!.emit('locationUpdate', {
        'orderId': requestId,
        'lat': location.latitude,
        'lng': location.longitude,
      });
    }
  }

  // الاتصال بخادم Socket.io
  void connectSocket() {
    socket = IO.io('${api}/', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket!.connect();

    socket!.onConnect((_) {
      socket!.emit('joinOrderRoom', {
        'role': role,
        'id': userId,
        'requestId': requestId,
      });
      if (role != 'delivery') {
        startDeliveryLocationTimeout();
      }
    });

    // استقبال تحديثات الموقع من السيرفر
    socket!.on('locationChanged', (data) {
      if (data == null || data['lat'] == null || data['lng'] == null) return;

      final lat = data['lat'];
      final lng = data['lng'];

      if (lat == 0.0 && lng == 0.0) return;

      final deliveryPos = LatLng(lat, lng);

      isDeliveryLocationAvailable = true;
      deliveryLocationTimeoutTimer?.cancel();

      updateDeliveryMarker(deliveryPos);  // ✅ فقط هنا نظهر الـ marker

      mapController?.animateCamera(CameraUpdate.newLatLng(deliveryPos));
    });



  }

  // دالة للاتصال بالهاتف
  void callNumber(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }
  @override
  Future<void> close() {
    locationSubscription?.cancel();
    socket?.disconnect();
    return super.close();
  }
  void startDeliveryLocationTimeout() {
    isDeliveryLocationAvailable = false;

    deliveryLocationTimeoutTimer?.cancel();

    deliveryLocationTimeoutTimer = Timer(Duration(seconds: 10), () {
      if (!isDeliveryLocationAvailable) {
        markers.removeWhere((m) => m.markerId.value == 'delivery_person');
        polylines.clear();
        emit(DeliveryLocationUnavailableState());
        emit(LocationUpdatedState());
      }
    });
  }


  Future<List<LatLng>> getRouteCoordinates(LatLng origin, LatLng destination) async {
    try {
      final response = await DioHelper.getData(
        url: 'https://maps.googleapis.com/maps/api/directions/json',
        query: {
          'origin': '${origin.latitude},${origin.longitude}',
          'destination': '${destination.latitude},${destination.longitude}',
          'key': 'AIzaSyAOVYRIgupAurZup5y1PRh8Ismb1A3lLao',
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        print('API Raw Response: ${response.data}');
        if (data['routes'] != null && data['routes'].isNotEmpty) {
          final points = data['routes'][0]['overview_polyline']['points'];
          return decodePolyline(points);
        } else {
          throw Exception('No routes found in API response');
        }
      } else {
        throw Exception('Failed to fetch route: Status ${response.statusCode}');
      }
    } catch (e) {
      print('Error in getRouteCoordinates: $e');
      return [];
    }
  }

  List<LatLng> decodePolyline(String encoded) {
    List<LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      polyline.add(LatLng(lat / 1E5, lng / 1E5));
    }

    return polyline;
  }
  double calculateDistance(LatLng p1, LatLng p2) {
    const R = 6371e3; // نصف قطر الأرض بالمتر
    final lat1 = p1.latitude * (3.141592653589793 / 180);
    final lat2 = p2.latitude * (3.141592653589793 / 180);
    final deltaLat = (p2.latitude - p1.latitude) * (3.141592653589793 / 180);
    final deltaLng = (p2.longitude - p1.longitude) * (3.141592653589793 / 180);

    final a =
        (sin(deltaLat / 2) * sin(deltaLat / 2)) +
            cos(lat1) * cos(lat2) *
                (sin(deltaLng / 2) * sin(deltaLng / 2));
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    final d = R * c;
    return d; // بالمتر
  }

}


