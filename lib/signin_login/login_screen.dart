
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {

    return BlocConsumer<LoginCubit, LoginStates>(
      listener: (context, state) {

      },
      builder: (context, state) => Scaffold(
        resizeToAvoidBottomInset: true, // هذا ضروري

        backgroundColor: AppColor.textColor1,
        body: SafeArea(

          child: LayoutBuilder(
            builder: (context, constraints) {
              final isPortrait =
                  constraints.maxHeight > constraints.maxWidth;
              final topHeight =
              isPortrait
                  ? constraints.maxHeight * 0.3
                  : constraints.maxHeight *
                  0.8; // تكيف عند الوضع الأفقي
              return  SingleChildScrollView(

                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(

                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          height: topHeight,
                          decoration: BoxDecoration(
                            color: AppColor.textColor1,
                            image: DecorationImage(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              image: AssetImage("assets/images/BG _asset_orange.png"), //
                              fit: BoxFit.cover,
                            ),

                          ),
                          child:Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              SizedBox(height: 50,),
                              Text(
                                "Log In",
                                style: AppTextStyles.headingLargeStyle,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Please sign in to your existing account",
                                style: AppTextStyles.bodyTextStyle.copyWith(color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColor.backgroundColor,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(20.0),
                                topRight: Radius.circular(20.0),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                      "Email",
                                      style:AppTextStyles.textFieldStyle ),
                                  SizedBox(height: 16,),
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
                                  SizedBox(height: 16,),

                                  Text(
                                      "Password",
                                      style:AppTextStyles.textFieldStyle ),
                                  SizedBox(height: 16,),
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
                                  SizedBox(height: 16,),
                                  Align(
                                    alignment: AlignmentDirectional(1.1, 0.0),
                                    child: TextButton(
                                      onPressed: () {

                                      },
                                      child:  Text("Forgot Password",
                                        style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.primaryColor,fontWeight: FontWeight.normal),),
                                    ),
                                  ),

                                  SizedBox(height: 16,),
                                  button(onPressed: () {

                                  }, text: "LOG IN "),
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text("Don't have an account ? "),
                                      TextButton(
                                        onPressed: () {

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
                                  const SizedBox(height: 16),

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
              );
            },
          ),
        ),
      ),

    );
  }
}
