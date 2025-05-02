import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
              padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 150.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 200.w,
                    height: 200.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 32.0.w,vertical: 32.0.h),
                      child: Image.asset(
                        "assets/images/location.png",
                        height: 200.h,
                        width: 200.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                   SizedBox(height: 40.h),

                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton.icon(
                      onPressed: _getUserLocation,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primaryColor, //
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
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

                   SizedBox(height: 16.h),

                  Text(
                    "DFOOD WILL ACCESS YOUR LOCATION\nONLY WHILE USING THE APP",
                    style: AppTextStyles.bodyTextStyle.copyWith(

                      fontWeight: FontWeight.normal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                   SizedBox(height: 24.h),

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
