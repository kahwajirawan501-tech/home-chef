import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/onbording_screen/onbording_data.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/login_screen.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: onboardingPages.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 24.0.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        onboardingPages[index].image,
                        height: 300.h,
                      ),
                       SizedBox(height: 34.h),
                      Text(
                        onboardingPages[index].title,
                        style:AppTextStyles.headingMediumStyle,
                        textAlign: TextAlign.center,
                      ),
                       SizedBox(height: 12.h),
                      Text(
                        onboardingPages[index].subtitle,
                        style: AppTextStyles.bodyTextStyle,
                        textAlign: TextAlign.center
                        ,
                      ),
                       SizedBox(height: 40.h),
                      SmoothPageIndicator(
                        controller: _controller,
                        count: onboardingPages.length,
                        effect: WormEffect(
                          activeDotColor: AppColor.primaryColor,
                          dotColor: AppColor.secondaryColor,

                          dotHeight: 10,
                          dotWidth: 10,
                        ),
                      ),
                       SizedBox(height: 30.h),
                      button(
                        onPressed: () {
                          if (index == onboardingPages.length - 1) {
                          } else {
                            _controller.nextPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        text: onboardingPages[index].buttonText

                      ),
                       SizedBox(height: 10.h),
                      TextButton(
                        onPressed: () {
                  navigateAndFinish(context: context,widget: HomeScreen1());
                  if (CacheHelper.getData(key: "accessToken")!=null){
                    if(CacheHelper.getData(key: "role")!=null&&CacheHelper.getData(key: "id")!=null){
                      SplashCubit.get(context).getInformationUserById(idChef: CacheHelper.getData(key: "id"), role: CacheHelper.getData(key: "role"));

                    }
                  }
                        },
                        child:  Text("Skip".tr,style: AppTextStyles.bodyTextStyle,),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
