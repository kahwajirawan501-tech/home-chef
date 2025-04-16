
import 'package:flutter/material.dart';
import 'package:home_chef/shared/styles/colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:AppColor.backgroundColor,
      body: Stack(
        children: [
          Positioned(
            top: 30,
            left: 1,
            child: Image.asset('assets/images/Ellipseblack.png', ),

          ),

          // الشعاع السفلي البرتقالي
          Positioned(
            bottom: -10,
            right: 2,
            child: Image.asset('assets/images/EllipseOrange.png', ),
          ),

          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/logo.png', //
                  width: 200,
                  height: 200,
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

