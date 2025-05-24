import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/states.dart';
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
          if (state.value == 201) {
            CacheHelper.saveData(
                key: 'accessToken', value: state.token)
                .then(
                  (value) {
                setState(() {
                  //   accessToken = state.token;
                });
              },//janakh3456
            );
            CacheHelper.saveData(
                key: 'refreshToken', value: state.refreshToken)
                .then(
                  (value) {
                setState(() {
                  //   accessToken = state.token;
                });
              },
            );
            navigateAndFinish(
                context: context, widget:HomeScreen1 ());

          }
        }
        if (state is SignINConformationErrorState) {

          if (state.error == 401) {
            showToast(
                text: "invalid email or password", state: ToastStates.EROOR);
          }//Bad Request
          if (state.error == 400) {
            showToast(
                text: "Bad Request", state: ToastStates.EROOR);
          }//
          if (state.error == 500) {
            showToast(
                text: "Internal server error", state: ToastStates.EROOR);
          }//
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
                                    "Verification",
                                    style: AppTextStyles.headingLargeStyle,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "We have sent a code to your email",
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
                                          "Code",
                                          style: AppTextStyles.textFieldStyle,
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            // resend
                                          },
                                          child: Text(
                                            "Resend",
                                            style: AppTextStyles.textFieldStyle,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16),
                                    defaultTextFieldLog(
                                      controller: codeController,
                                      type: TextInputType.number,
                                      hint: "",
                                      validate: (value) {
                                        if (value!.isEmpty)
                                          return "code must not be empty";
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
                                      text: "Verify",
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
//Scaffold(
//             resizeToAvoidBottomInset: true, // هذا ضروري
//
//             backgroundColor: AppColor.textColor1,
//             body: SafeArea(
//               child: LayoutBuilder(
//                 builder: (context, constraints) {
//                   final isPortrait =
//                       constraints.maxHeight > constraints.maxWidth;
//                   final topHeight =
//                       isPortrait
//                           ? constraints.maxHeight * 0.3
//                           : constraints.maxHeight *
//                               0.8; // تكيف عند الوضع الأفقي
//
//                   return SingleChildScrollView(
//                     child: ConstrainedBox(
//                       constraints: BoxConstraints(
//                         minHeight: constraints.maxHeight,
//                       ),
//                       child: IntrinsicHeight(
//                         child: Column(
//                           children: [
//                             // الجزء العلوي
//                             Container(
//                               width: double.infinity,
//                               height: topHeight,
//                               decoration: BoxDecoration(
//                                 color: AppColor.textColor1,
//                                 image: DecorationImage(
//                                   alignment: AlignmentDirectional(-1.0, -1.0),
//                                   image: AssetImage(
//                                     "assets/images/BG _asset_orange.png",
//                                   ),
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 24.0,
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       children: [
//                                         GestureDetector(
//                                           onTap: () => Navigator.pop(context),
//                                           child: Container(
//                                             height: 40,
//                                             width: 40,
//                                             decoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(50),
//                                               color: Colors.white,
//                                             ),
//                                             child: Center(
//                                               child: Icon(
//                                                 Icons.arrow_back_ios_new,
//                                                 color: AppColor.textColor1,
//                                                 size: 16,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(height: 30),
//                                   Text(
//                                     "Verification",
//                                     style: AppTextStyles.headingLargeStyle,
//                                   ),
//                                   SizedBox(height: 8),
//                                   Text(
//                                     "We have sent a code to your email",
//                                     style: AppTextStyles.bodyTextStyle.copyWith(
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                   SizedBox(height: 4),
//                                   Text(
//                                     "example@gmail.com",
//                                     style: AppTextStyles.bodyTextStyle.copyWith(
//                                       color: Colors.white,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//                             // الجزء السفلي
//                             Expanded(
//                               child: Container(
//                                 width: double.infinity,
//                                 decoration: BoxDecoration(
//                                   color: AppColor.backgroundColor,
//                                   borderRadius: BorderRadius.only(
//                                     topLeft: Radius.circular(20.0),
//                                     topRight: Radius.circular(20.0),
//                                   ),
//                                 ),
//                                 padding: const EdgeInsets.all(24.0),
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text(
//                                           "Code",
//                                           style: AppTextStyles.textFieldStyle,
//                                         ),
//                                         GestureDetector(
//                                           onTap: () {
//                                             // resend
//                                           },
//                                           child: Text(
//                                             "Resend",
//                                             style: AppTextStyles.textFieldStyle,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     SizedBox(height: 16),
//                                     defaultTextFieldLog(
//                                       controller: codeController,
//                                       type: TextInputType.number,
//                                       hint: "",
//                                       validate: (value) {
//                                         if (value!.isEmpty)
//                                           return "code must not be empty";
//                                         return null;
//                                       },
//                                     ),
//                                     SizedBox(height: 16),
//                                     button(
//                                       onPressed: () {
//                                         // verify
//                                       },
//                                       text: "Verify",
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),