import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationAccess extends StatefulWidget {
  const LocationAccess({super.key});

  @override
  State<LocationAccess> createState() => _LocationAccessState();
}

class _LocationAccessState extends State<LocationAccess> {
  String? locationMessage;

  Future<void> _getUserLocation() async {
    var status = await Permission.location.request();

    if (status.isGranted) {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        locationMessage =
        "Lat: ${position.latitude}, Long: ${position.longitude}";
      });
    } else if (status.isDenied) {
      setState(() {
        locationMessage = "Location permission denied";
      });
    } else if (status.isPermanentlyDenied) {
      openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(

          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0,vertical: 150),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Image.asset(
                        "assets/images/location.png",
                        height: 200,
                        width: 200,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _getUserLocation,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primaryColor, //
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: Icon(Icons.location_on, color: Colors.white),
                      label: Text(
                        "ACCESS LOCATION",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                      ),

                    ),
                  ),

                  const SizedBox(height: 16),

                  Text(
                    "DFOOD WILL ACCESS YOUR LOCATION\nONLY WHILE USING THE APP",
                    style: AppTextStyles.bodyTextStyle.copyWith(

                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  if (locationMessage != null)
                    Text(
                      locationMessage!,
                      style: const TextStyle(color: Colors.black),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
