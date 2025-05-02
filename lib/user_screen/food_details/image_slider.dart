import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/styles/colors.dart';

class ImageSlider extends StatefulWidget {
  @override
  _ImageSliderState createState() => _ImageSliderState();
}

class _ImageSliderState extends State<ImageSlider> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  List<String> imagePaths = [
    "assets/images/burger.png",
    "assets/images/Image.png",
    "assets/images/Image.png",
    // أضف المسارات اللي تريدها هنا
  ];

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return orientation == Orientation.portrait?Column(
      children: [
        SizedBox(
          height: 200.h,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            child: PageView.builder(
              controller: _pageController,
              itemCount: imagePaths.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  imagePaths[index],
                  fit: BoxFit.contain,
                );
              },
            ),
          ),
        ),
         SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(imagePaths.length, (index) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin:  EdgeInsets.symmetric(horizontal: 4.w),
              width: _currentPage == index ? 12.w : 8.w,
              height: _currentPage == index ? 12 .h: 8.h,
              decoration: BoxDecoration(
                color: _currentPage == index ?AppColor.primaryColor : Colors.grey,
                shape: BoxShape.circle,
              ),

            );
          }),
        ),
      ],
    ):Column(

      children: [
        SizedBox(
          height: 150.h,
          width: 100.w,
          child: ClipRRect(
            borderRadius: BorderRadius.all(Radius.circular(25.r)),
            child: PageView.builder(
              controller: _pageController,
              itemCount: imagePaths.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Image.asset(
                  imagePaths[index],
                  fit: BoxFit.contain,
                );
              },
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,

          children: List.generate(imagePaths.length, (index) {
            return AnimatedContainer(
              duration: Duration(milliseconds: 300),
              margin:  EdgeInsets.symmetric(horizontal: 4.w),
              width: _currentPage == index ? 12.w : 8.w,
              height: _currentPage == index ? 12 .h: 8.h,
              decoration: BoxDecoration(
                color: _currentPage == index ?AppColor.primaryColor : Colors.grey,
                shape: BoxShape.circle,
              ),

            );
          }),
        ),
      ],
    );
  }
}
