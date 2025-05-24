
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';
import 'package:home_chef/signin_login/login_screen.dart';

class ChangePassword extends StatefulWidget {
final String email;
  const ChangePassword({super.key, required this.email});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  final TextEditingController codeController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<LoginCubit, LoginStates>(
      listener: (context, state) {
        if (state is ResetPasswordSuccessState) //نجاح او فشل التسجيل
            {
          if (state.value == 201) {

            navigateAndFinish(
                context: context, widget:LoginScreen());

          }
        }
          if (state is ResetPasswordErrorState) {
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
                          Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 16.0.w,vertical: 16.h),
                            child:
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Directionality.of(context) == TextDirection.rtl ? backIconsRight(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },height: 40,width: 40):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                                  Navigator.pop(context);

                                },height: 40,width: 40):Text("")
                              ],
                            ),
                          ),
                          SizedBox(height: 35),
                          Text(
                            "Change Password",
                            style: AppTextStyles.headingLargeStyle,
                            textAlign: TextAlign.center,

                          ),
                          SizedBox(height: 8),
                          Text(
                            "Please enter the code and password",
                            style: AppTextStyles.bodyTextStyle.copyWith(color: Colors.white),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 600,
                      decoration: BoxDecoration(borderRadius: BorderRadius.only(topLeft:
                      Radius.circular(25),topRight:Radius.circular(25), ),
                          color: AppColor.backgroundColor
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24.0, vertical: 24.0),
                        child:  Form(
                           key: formKey,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  "Code",
                                  style:AppTextStyles.textFieldStyle ),
                              SizedBox(height: 16,),
                              defaultTextFieldLog(
                                controller: codeController,
                                type: TextInputType.number,
                                hint: "*******",
                                validate: (String? value) {
                                  if (value!.isEmpty) {
                                    return "code must not be empty";
                                  }

                                  return null;
                                },
                              ),
                              SizedBox(height: 16,),
                              Text(
                                  "NewPassword",
                                  style:AppTextStyles.textFieldStyle ),
                              SizedBox(height: 16.h,),
                              defaultTextFieldLog(
                                controller: newPasswordController,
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
                              SizedBox(height: 16,),
                              button(onPressed: () {
    if(formKey.currentState!.validate()){
      LoginCubit.get(context).postResetPassword(email: widget.email,
          token: codeController.text, newPassword: newPasswordController.text);
    }
                              }, text: "Continue"),

                            ],
                          ),
                        ),


                      ),
                    ),
                  ],
                ),



              )

                    ),
              if (state is ResetPasswordLoadingState)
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
