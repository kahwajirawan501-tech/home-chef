import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/chef/Home/CustomBottomNav.dart';
import 'package:home_chef/chef/Home/HomeScreen.dart';
import 'package:home_chef/delivery/home_delivery.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/states.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';

class Verification extends StatefulWidget {
  final String email;
  const Verification({super.key, required this.email});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  final TextEditingController codeController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SignInCubit, SignINStates>(
      listener: (context, state) {
        if (state is SignINConformationSuccessState) //نجاح او فشل التسجيل
            {

            CacheHelper.saveData(key: 'accessToken', value: state.signInModel.accessToken);
            CacheHelper.saveData(key: 'refreshToken', value: state.signInModel.refreshToken);
            CacheHelper.saveData(key: 'id', value: state.signInModel.user!.id);
            CacheHelper.saveData(key: 'role', value: state.signInModel.user!.role);
            CacheHelper.saveData(key: 'email', value: state.signInModel.user!.email);
            CacheHelper.saveData(key: 'fullName', value: state.signInModel.user!.fullName);
            SplashCubit.get(context).getInformationUserById(idChef:state.signInModel.user!.id.toString(), role: state.signInModel.user!.role.toString());

            if(CacheHelper.getData(key: "role")=="user"){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen1()),
              );
            }
            else if(CacheHelper.getData(key: "role")=="delivery"){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => DeliveryHomeScreen()),
              );

            }
            else if(CacheHelper.getData(key: "role")=="chef"){
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) =>CustomBottomNav()),
              );

            }
            else{
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen1()),
              );
            }

        }
        if (state is SignINConformationErrorState) {

          showToast(
              text: state.message, state: ToastStates.EROOR);
        }
      },
      builder:
          (context, state) =>  Stack(
            children: [
              Scaffold(
                backgroundColor: AppColor.textColor1,
                body: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        height:orientation == Orientation.portrait?MediaQuery
                            .of(context)
                            .size
                            .height * 0.31:MediaQuery
                            .of(context)
                            .size
                            .height * 0.6 ,
                        decoration: BoxDecoration(
                          color: AppColor.textColor1,
                          image: const DecorationImage(
                            alignment: AlignmentDirectional(-1.0, -1.0),
                            image: AssetImage("assets/images/BG _asset_orange.png"),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height:80.h),
                        Text(
                                    "Verification".tr,
                                    style: AppTextStyles.headingLargeStyle,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "We have sent a code to your email".tr,
                                    style: AppTextStyles.bodyTextStyle.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    widget.email??"example@gmail.com",
                                    style: AppTextStyles.bodyTextStyle.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                          ],
                        ),
                      ),

                      Container(
                        height: 600.h,
                        decoration: BoxDecoration(borderRadius: BorderRadius.only(topLeft:
                        Radius.circular(25.r),topRight:Radius.circular(25.r), ),
                            color: AppColor.backgroundColor
                        ),
                        child: Padding(
                          padding:  EdgeInsets.symmetric(
                              horizontal: 24.0.w, vertical: 24.0.h),
                          child: Form(
                            key: formKey,

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                              Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "Code".tr,
                                          style: AppTextStyles.textFieldStyle,
                                        ),
                                        // GestureDetector(
                                        //   onTap: () {
                                        //     // resend
                                        //   },
                                        //   child: Text(
                                        //     "Resend",
                                        //     style: AppTextStyles.textFieldStyle,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    defaultTextFieldLog(
                                      controller: codeController,
                                      type: TextInputType.number,
                                      hint: "",
                                      validate: (value) {
                                        if (value!.isEmpty)
                                          return "code must not be empty".tr;
                                        return null;
                                      },
                                    ),
                                    SizedBox(height: 16),
                                    button(
                                      onPressed: () {
                                        if(formKey.currentState!.validate()){
                                          SignInCubit.get(context).postSinInConformation(
                                              email: widget.email, code: codeController.text);
                                        }
                                      },
                                      text: "Verify".tr,
                                    ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (state is SignINConformationLoadingState)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColor.primaryColor,),
                  ),
                ),
            ],
          ),
    );
  }
}
