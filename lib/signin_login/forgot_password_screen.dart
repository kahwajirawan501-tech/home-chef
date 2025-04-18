
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final TextEditingController emailController = TextEditingController();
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
                  0.8; // تك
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
                                "Forgot Password",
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
                                  button(onPressed: () {

                                  }, text: "Send Code"),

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
