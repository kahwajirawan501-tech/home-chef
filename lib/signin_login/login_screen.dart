
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';
import 'package:home_chef/signin_login/forgot_password_screen.dart';
import 'package:home_chef/signin_login/sign_in_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {


    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<LoginCubit, LoginStates>(
      listener: (context, state) {
        if (state is LoginSuccessState) //نجاح او فشل التسجيل
            {
          if (state.value == 201) {
            CacheHelper.saveData(
                key: 'accessToken', value: state.token)
                .then(
                  (value) {
                setState(() {
               //   accessToken = state.token;
                });
              },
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
            // navigateAndFinish(
            //     context: context, widget: ());
            Navigator.pop(context);
          }
        }
        if (state is LoginErrorState) {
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
      builder: (context, state) =>
          Stack(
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
                                    "Log In",
                                     style: AppTextStyles.headingLargeStyle,
                                   textAlign: TextAlign.center,
                                   ),
                                   SizedBox(height: 8.h),
                                   Text(
                                    "Please sign in to your existing account",
                                     style: AppTextStyles.bodyTextStyle.copyWith(color: Colors.white),
                                    textAlign: TextAlign.center,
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
                                Text(
                                    "Email",
                                    style:AppTextStyles.textFieldStyle ),
                                SizedBox(height: 16.h,),
                                defaultTextFieldLog(
                                  controller: emailController,
                                  type: TextInputType.emailAddress,
                                  hint: "example@gmail.com",
                                  validate: (String? value) {
                                    if (value!.isEmpty) {
                                      return "email must not be empty";
                                    }
                                    if (!value.endsWith('@gmail.com')) {
                                      return "email must end with @gmail.com";
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16.h,),

                                Text(
                                    "Password",
                                    style:AppTextStyles.textFieldStyle ),
                                SizedBox(height: 16.h,),
                                defaultTextFieldLog(
                                  controller: passwordController,
                                  hint: "**********",
                                  validate: (String? value) {
                                    if (value!.isEmpty) {
                                      return "password must not be empty";
                                    }
                                    return null;
                                  },
                                  suffixPressed: () {
                                    LoginCubit.get(context).changePasswordVisibility();
                                  },
                                  suffix: LoginCubit
                                      .get(context)
                                      .suffix,
                                  isPassword: LoginCubit
                                      .get(context)
                                      .isPasswordShown,
                                  type: TextInputType.visiblePassword,
                                ),
                                SizedBox(height: 16.h,),
                                Align(
                                  alignment: AlignmentDirectional(1.1, 0.0),
                                  child: TextButton(
                                    onPressed: () {
                                      navigateTo(context: context,widget: ForgetPassword());
                                    },
                                    child:  Text("Forgot Password",
                                      style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.primaryColor,fontWeight: FontWeight.normal),),
                                  ),
                                ),

                                SizedBox(height: 16.h,),
                                button(onPressed: () {

                  if(formKey.currentState!.validate()){
                    LoginCubit.get(context).postLogin(email: emailController.text, password: passwordController.text);
                  }
                                }, text: "LOG IN "),
                                 SizedBox(height: 16.h),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text("Don't have an account ? "),
                                    TextButton(
                                      onPressed: () {
                                        navigateTo(widget: SignInScreen(),context: context);
                                      },
                                      child:  Text("SIGN UP",style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.primaryColor), ),
                                    ),
                                  ],
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: TextButton(
                                    onPressed: () {

                                    },
                                    child:  Text("Or",
                                      style: AppTextStyles.bodyTextStyle.copyWith(color: AppColor.textColor2,fontWeight: FontWeight.normal),),
                                  ),
                                ),
                                 SizedBox(height: 16.h),

                                buttonGoogle(

                                    onPressed: () {

                                    }),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (state is LoginLoadingState)
                Container(
                  color: Colors.black.withOpacity(0.3),
                  child: Center(
                    child: CircularProgressIndicator(color: AppColor.primaryColor,),
                  ),
                ),
            ],
          )

    );
  }
}
