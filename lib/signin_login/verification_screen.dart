import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_login/cubit.dart';
import 'package:home_chef/signin_login/cubit_login/states.dart';

class Verification extends StatefulWidget {
  const Verification({super.key});

  @override
  State<Verification> createState() => _VerificationState();
}

class _VerificationState extends State<Verification> {
  final TextEditingController codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<LoginCubit, LoginStates>(
      listener: (context, state) {},
      builder:
          (context, state) => Scaffold(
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

                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          children: [
                            // الجزء العلوي
                            Container(
                              width: double.infinity,
                              height: topHeight,
                              decoration: BoxDecoration(
                                color: AppColor.textColor1,
                                image: DecorationImage(
                                  alignment: AlignmentDirectional(-1.0, -1.0),
                                  image: AssetImage(
                                    "assets/images/BG _asset_orange.png",
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24.0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        GestureDetector(
                                          onTap: () => Navigator.pop(context),
                                          child: Container(
                                            height: 40,
                                            width: 40,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: Colors.white,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.arrow_back_ios_new,
                                                color: AppColor.textColor1,
                                                size: 16,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 30),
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
                                    "example@gmail.com",
                                    style: AppTextStyles.bodyTextStyle.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // الجزء السفلي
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
                                padding: const EdgeInsets.all(24.0),
                                child: Column(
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
                                        // verify
                                      },
                                      text: "Verify",
                                    ),
                                  ],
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
