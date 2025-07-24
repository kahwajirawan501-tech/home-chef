import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'dart:async';

class TrackingScreen extends StatefulWidget {
  @override
  _TrackingScreenState createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  late LatLng userLocation;
  late LatLng deliveryLocation;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    userLocation = LatLng(33.5138, 36.2765); // موقع المستخدم في دمشق
    deliveryLocation = LatLng(33.5110, 36.2750); // موقع الدليفري في دمشق (مثال)

    // تحديث موقع الدليفري كل ثانية (محاكاة الحركة)
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        // تحريك موقع الدليفري نحو الموقع الهدف بشكل تدريجي
        deliveryLocation = LatLng(
          deliveryLocation.latitude + 0.00001,
          deliveryLocation.longitude + 0.00001,
        );
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel(); // إيقاف التحديث عند الخروج من الشاشة
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تعقب الطلب")),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: userLocation,
          initialZoom: 15,
        ),
        children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: ['a', 'b', 'c'],
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: userLocation,
               child:  Icon(Icons.person_pin_circle, color: Colors.blue, size: 40),
              ),
              Marker(
                point: deliveryLocation,
                child:   Icon(Icons.delivery_dining, color: Colors.red, size: 40),
              ),
            ],
          ),
          PolylineLayer(
            polylines: [
              Polyline(
                points: [userLocation, deliveryLocation],
                color: Colors.green,
                strokeWidth: 4,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
