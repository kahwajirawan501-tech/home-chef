import 'package:get/get.dart';
import 'package:home_chef/onbording_screen/onbording_model.dart';

List<OnBoardingModel> onboardingPages = [
  OnBoardingModel(
    image: 'assets/images/onbording1.png',
    title: "All your favorites".tr,
    subtitle: "Get all your loved foods in one cozy place,you just place the order & we do the rest.".tr,
    buttonText: "NEXT".tr,
  ),

  OnBoardingModel(
    image: 'assets/images/onbording2.png',
    title: "Order from chosen chef".tr,
    subtitle: "You pick your favorite chef & enjoy the meal.".tr,
    buttonText: "NEXT".tr,
  ),
  OnBoardingModel(
    image: 'assets/images/onbording3.png',
    title: "Free delivery offers".tr,
    subtitle: "Get all your loved foods in one cozy place,you just place the order & we do the rest.".tr,
    buttonText: "GET STARTED".tr,
  ),
];
