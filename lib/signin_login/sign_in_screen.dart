
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_signin/cubit.dart';
import 'package:home_chef/signin_login/cubit_signin/states.dart';
import 'package:home_chef/signin_login/verification_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SignInCubit, SignINStates>(
        listener: (context, state) {
          if (state is SignINSuccessState) //نجاح او فشل التسجيل
              {
            if (state.value == 201) {

              navigateTo(
                  context: context, widget:Verification (email: emailController.text,));
            }
          }
          if (state is SignINErrorState) {
            if (state.error == 401) {
              showToast(
                  text: "invalid email or password", state: ToastStates.SUCCESS);
            }//Bad Request
            if (state.error == 400) {
              showToast(
                  text: "Email already exists", state: ToastStates.SUCCESS);
            }//
            if (state.error == 500) {
              showToast(
                  text: "Internal server error", state: ToastStates.SUCCESS);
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
                                padding: const EdgeInsets.symmetric(horizontal: 16.0,vertical: 16),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                                      Navigator.pop(context);
                                    },height: 40,width: 40):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                                      Navigator.pop(context);

                                    },height: 40,width: 40):Text("")
                                  ],
                                ),
                              ),
                              const SizedBox(height: 35),
                              Text(
                                "Sign Up",
                                style: AppTextStyles.headingLargeStyle,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "Please sign up to get started",
                                style: AppTextStyles.bodyTextStyle.copyWith(
                                    color: Colors.white),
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
                            child: Form(
                              key: formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Name", style: AppTextStyles.textFieldStyle),
                                  const SizedBox(height: 8),
                                  defaultTextFieldLog(
                                    controller: nameController,
                                    type: TextInputType.text,
                                    hint: "name",
                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "name must not be empty"
                                        : null,
                                  ),
                                  const SizedBox(height: 16),
                                  Text("Email", style: AppTextStyles.textFieldStyle),
                                  const SizedBox(height: 8),
                                  defaultTextFieldLog(
                                    controller: emailController,
                                    type: TextInputType.emailAddress,
                                    hint: "example@gmail.com",
                                    validate: (value) {
                                      if (value!.isEmpty)
                                        return "email must not be empty";
                                      if (!value.endsWith('@gmail.com'))
                                        return "email must end with @gmail.com";
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 16),
                                  Text("Password", style: AppTextStyles.textFieldStyle),
                                  const SizedBox(height: 8),
                                  defaultTextFieldLog(
                                    controller: passwordController,
                                    hint: "**********",
                                    isPassword: SignInCubit
                                        .get(context)
                                        .isPasswordShown,
                                    suffix: SignInCubit
                                        .get(context)
                                        .suffix,
                                    suffixPressed: () {
                                      SignInCubit
                                          .get(context)
                                          .changePasswordVisibility();
                                    },
                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "password must not be empty"
                                        : null,
                                    type: TextInputType.visiblePassword,
                                  ),

                                  const SizedBox(height: 60),
                                  button(
                                    onPressed: () {
                                      if(formKey.currentState!.validate()){
                                        SignInCubit.get(context).postSinIn(
                                            fullName: nameController.text,
                                            email: emailController.text,
                                            password: passwordController.text);
                                      }
                                    },
                                    text: "Sign Up",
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
                if (state is SignINLoadingState)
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
