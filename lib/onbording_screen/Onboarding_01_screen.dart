import 'package:flutter/material.dart';
import 'package:home_chef/onbording_screen/onbording_data.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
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
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        onboardingPages[index].image,
                        height: 300,
                      ),
                      const SizedBox(height: 34),
                      Text(
                        onboardingPages[index].title,
                        style:AppTextStyles.headingMediumStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        onboardingPages[index].subtitle,
                        style: AppTextStyles.bodyTextStyle,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),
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
                      const SizedBox(height: 30),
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
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () {

                        },
                        child:  Text("Skip",style: AppTextStyles.bodyTextStyle,),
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
