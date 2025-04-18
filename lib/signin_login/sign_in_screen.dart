
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/states.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController retypePasswordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final topHeight = MediaQuery.of(context).size.height * 0.3;
    return BlocConsumer<SignInCubit, SignINStates>(
      listener: (context, state) {

      },
      builder: (context, state) => Scaffold(
        resizeToAvoidBottomInset: true, //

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
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [

                                    Container(
                                      height: 40,
                                      width: 40,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(Radius.circular(50)),
                                          color: Colors.white),

                                      child: Center(child: Icon(Icons.arrow_back_ios_new,color: AppColor.textColor1,size: 16,)),),
                                  ],
                                ),
                              ),
                              SizedBox(height: 50,),
                              Text(
                                "Sign Up",
                                style: AppTextStyles.headingLargeStyle,
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 8),
                              Text(
                                "Please sign up to get started",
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
                                      "Name",
                                      style:AppTextStyles.textFieldStyle ),
                                  SizedBox(height: 16,),
                                  defaultTextFieldLog(
                                    controller: nameController,
                                    type: TextInputType.text,
                                    hint: "name",
                                    validate: (String? value) {
                                      if (value!.isEmpty) {
                                        return "name must not be empty";
                                      }

                                      return null;
                                    },
                                  ),
                                  SizedBox(height: 16,),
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
                                      SignInCubit.get(context).changePasswordVisibility();
                                    },
                                    suffix: SignInCubit
                                        .get(context)
                                        .suffix,
                                    isPassword: SignInCubit
                                        .get(context)
                                        .isPasswordShown,
                                    type: TextInputType.visiblePassword,
                                  ),
                                  SizedBox(height: 16,),

                                  Text(
                                      "Re-Type Password",
                                      style:AppTextStyles.textFieldStyle ),
                                  SizedBox(height: 16,),
                                  defaultTextFieldLog(
                                    controller: retypePasswordController,
                                    hint: "**********",
                                    validate: (String? value) {
                                      if (value!.isEmpty) {
                                        return "password must not be empty";
                                      }
                                      return null;
                                    },
                                    suffixPressed: () {
                                      SignInCubit.get(context).changeRepPasswordVisibility();
                                    },
                                    suffix: SignInCubit
                                        .get(context)
                                        .suffix,
                                    isPassword: SignInCubit
                                        .get(context)
                                        .isPasswordShownRep,
                                    type: TextInputType.visiblePassword,
                                  ),
                                  SizedBox(height: 16,),

                                  button(onPressed: () {

                                  }, text: "Sign Up"),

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
