
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/signin_login/cubit_chef/cubit.dart';
import 'package:home_chef/signin_login/cubit_chef/states.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';

import 'package:home_chef/user_screen/component/Dropdown_Component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:home_chef/user_screen/component/cv_component.dart';

class ChefSubmitScreen extends StatefulWidget {
  const ChefSubmitScreen({super.key});

  @override
  State<ChefSubmitScreen> createState() => _ChefSubmitScreenState();
}

class _ChefSubmitScreenState extends State<ChefSubmitScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  final TextEditingController experienceController = TextEditingController();

  File? selectedFile;
  var formKey = GlobalKey<FormState>();
 String ?gender;
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<ChefCubit, ChefSubmitStates>(
        listener: (context, state) {
          if(state is ChefSubmitPDFSuccessState){
            if(selectedFile!=null){

                ChefCubit.get(context).postSubmitChef(
                  fullName: nameController.text,
                  email: emailController.text,
                  phoneNumber: phoneNumberController.text,
                  address: addressController.text,
                  gender: gender.toString(),
                  experience: experienceController.text,
                  categories:ChefCubit.get(context).selectedItems,
                  age: ageController.text ,

                );

            }

          }
          else if(state is ChefSubmitPDFErrorState){
            showToast(text: "${"error when cv upload".tr}${state.message}", state: ToastStates.EROOR);

          }
          if (state is ChefSubmitSuccessState) {
            showToast(
                text: "Your request to join as a chef has been sent, awaiting management review.".tr, state: ToastStates.SUCCESS);
             nameController.clear();
             emailController .clear();
            phoneNumberController .clear();
             addressController .clear();
             genderController .clear();
             experienceController .clear();
             ChefCubit.get(context).selectedItems.clear();
             selectedFile=null;
             ageController.clear();
             Navigator.pop(context);
          }
          if (state is ChefSubmitErrorState) {
             showToast(
                  text: "${"error".tr}${state.message}", state: ToastStates.EROOR);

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
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                                      ChefCubit.get(context).selectedItems.clear();
                                      Navigator.pop(context);
                                    },height: 40,width: 40):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                                      ChefCubit.get(context).selectedItems.clear();
                                      Navigator.pop(context);

                                    },height: 40,width: 40):Text("")
                                  ],
                                ),
                              ),
                               SizedBox(height: 35.h),
                              Text(
                                "Submit the chef  form".tr,
                                style: AppTextStyles.headingLargeStyle,
                                textAlign: TextAlign.center,
                              ),
                               SizedBox(height: 8.h),
                              Text(
                                "Please submit to get started".tr,
                                style: AppTextStyles.bodyTextStyle.copyWith(
                                    color: Colors.white),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),

                        Container(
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
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Full Name".tr, style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  defaultTextFieldLog(
                                    controller: nameController,
                                    type: TextInputType.text,
                                    hint: "name".tr,
                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "name must not be empty".tr
                                        : null,
                                  ),
                                   SizedBox(height: 16.h),
                                  Text("Email".tr, style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  defaultTextFieldLog(
                                    controller: emailController,
                                    type: TextInputType.emailAddress,
                                    hint: "example@gmail.com",
                                    validate: (value) {
                                      if (value!.isEmpty)
                                        return "email must not be empty".tr;
                                      if (!value.endsWith('@gmail.com'))
                                        return "email must end with @gmail.com".tr;
                                      return null;
                                    },
                                  ),
                                   SizedBox(height: 16.h),
                                  Text("PhoneNumber".tr, style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  defaultTextFieldLog(
                                    controller: phoneNumberController,
                                    hint: "**********",

                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "PhoneNumber must not be empty".tr
                                        : null,
                                    type: TextInputType.number,
                                  ),
                                   SizedBox(height: 16.h),
                                  Text("Address".tr,
                                      style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  defaultTextFieldLog(
                                    controller: addressController,
                                    hint: "**********",

                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "Address must not be empty".tr
                                        : null,
                                    type: TextInputType.text,

                                  ),
                                   SizedBox(height: 16.h),
                                  SizedBox(height: 16.h),
                                  Text("Age".tr,
                                      style: AppTextStyles.textFieldStyle),
                                  SizedBox(height: 8.h),
                                  defaultTextFieldLog(
                                    controller: ageController,
                                    hint: "**********",

                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "age must not be empty".tr
                                        : null,
                                    type: TextInputType.number,

                                  ),
                                  SizedBox(height: 16.h),
                                  Text("Gender".tr,
                                      style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),

                                  dropdownComponent(items: ["female".tr,"male".tr], onChanged: (value) {
                                   setState(() {
                                     gender=value;
                                   });
                                  },selectedValue: gender),
                                   SizedBox(height: 16.h),
                                  Text("Experience".tr, style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  defaultTextFieldLog(
                                    controller: experienceController,
                                    type: TextInputType.text,
                                    hint: "ex..",
                                    validate: (value) =>
                                    value!.isEmpty
                                        ? "experience must not be empty".tr
                                        : null,
                                  ),
                                   SizedBox(height: 16.h),
                                  Text("categories".tr, style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  SizedBox(
                                    height: 40.h,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      shrinkWrap: true,
                                      itemCount: SplashCubit.get(context).categoriesList.length,
                                      itemBuilder: (context, index) {
                                        final label = SplashCubit.get(context).categoriesList[index].name.toString();

                                        return GestureDetector(
                                          onTap: () {
                                           setState(() {
                                             ChefCubit.get(context). toggleSelection(label);

                                           });

                                          },
                                          child: category(
                                            label: label,
                                            context: context,
                                            isSelected: ChefCubit.get(context).isSelected(label),

                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                   SizedBox(height: 16.h),
                                  Text("Cv".tr, style: AppTextStyles.textFieldStyle),
                                   SizedBox(height: 8.h),
                                  cvComponent(
                                    fileName:
                                  selectedFile != null
                                      ? selectedFile!.path.split('/').last  // اسم الملف فقط
                                      : "No file has been selected.".tr,
                                    onTap: () async {
                                    File? file = await pickPdfFile();
                                    if (file != null) {
                                   setState(() {
                                     selectedFile = file;
                                     print('${"The file has been selected: ".tr}${file.path}');
                                   });
                                    }
                                      },),
                                   SizedBox(height: 50.h),
                                  button(
                                    onPressed: () {
    if(formKey.currentState!.validate()){
      if(formKey.currentState!.validate()){
                                   if(selectedFile==null){
                                       ChefCubit.get(context).postSubmitChef(
                                         fullName: nameController.text,
                                         email: emailController.text,
                                         phoneNumber: phoneNumberController.text,
                                         address: addressController.text,
                                         gender: gender.toString(),
                                         experience: experienceController.text,
    age: ageController .text,
    categories:ChefCubit.get(context).selectedItems,
                                       );

                                   }
                                   else{
    ChefCubit.get(context).postFile(selectedFile!);

    }}   }
    }
                                    ,
                                    text: "Sign Up".tr,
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
                if (state is ChefSubmitLoadingState)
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
