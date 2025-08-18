import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/setting/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/setting/cubit/states.dart';


class PassWordScreen extends StatefulWidget {
   PassWordScreen({Key? key}) : super(key: key);

  @override
  State<PassWordScreen> createState() => _PassWordScreenState();
}

class _PassWordScreenState extends State<PassWordScreen> {
  var oldPasswordController=TextEditingController();

   var newPasswordController=TextEditingController();
  var formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SettingCubit,SettingStates>(

      listener:  (context, state) {
        if(state is ChangeSucsessfulPassWord){
          showToast(text:"the password editing sucsessful".tr, state: ToastStates.SUCCESS);

          Navigator.pop(context);
        }
        if(state is ChangeErrorPassWord){
          showToast(text:"error".tr, state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) {
        return  Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.backgroundColor,
              appBar:appbar(
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Update Password".tr, style: AppTextStyles.searchTextStyle),
                  ],
                ),
                context: context,
                leadingWidget: Builder(
                  builder: (context) => Directionality.of(context) == TextDirection.rtl
                      ? backIconsRight(onPressed: () => Navigator.pop(context))
                      : backIconsLeft(onPressed: () => Navigator.pop(context)),
                ),
                visibleRight: false,
              ),
              body:Container(
                color:AppColor.backgroundColor ,
                height: double.infinity,
                width: double.infinity,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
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
                              "Old Password".tr,
                              style:AppTextStyles.textFieldStyle ),
                          SizedBox(height: 16.h,),
                          defaultTextFieldLog(
                            controller: oldPasswordController,
                            hint: "**********",
                            validate: (String? value) {
                              if (value!.isEmpty) {
                                return "password must not be empty".tr;
                              }
                              return null;
                            },
                            suffixPressed: () {
                              SettingCubit.get(context).changeOldPasswordVisibility();
                            },
                            suffix: SettingCubit
                                .get(context)
                                .oldSuffix,
                            isPassword: SettingCubit
                                .get(context)
                                .isOldPasswordShown,
                            type: TextInputType.visiblePassword,
                          ),
                          SizedBox(height: 16.h,),

                          Text(
                              "New Password".tr,
                              style:AppTextStyles.textFieldStyle ),
                          SizedBox(height: 16.h,),
                          defaultTextFieldLog(
                            controller: newPasswordController,
                            hint: "**********",
                            validate: (String? value) {
                              if (value!.isEmpty) {
                                return "password must not be empty".tr;
                              }
                              return null;
                            },
                            suffixPressed: () {
                              SettingCubit.get(context).changeNewPasswordVisibility();
                            },
                            suffix: SettingCubit
                                .get(context)
                                .newSuffix,
                            isPassword: SettingCubit
                                .get(context)
                                .isNewPasswordShown,
                            type: TextInputType.visiblePassword,
                          ),


                        ],

                      ),
                    ),
                  ),
                ),

              ) ,
              bottomNavigationBar:Padding(
                padding: const EdgeInsets.all(16.0),
                child: button(onPressed: () {

                  if(formKey.currentState!.validate()){
                    if(CacheHelper.getData(key: "email")==null){
                      showToast(text:"error in email ".tr, state: ToastStates.EROOR);
                    }
                    if(CacheHelper.getData(key: "email")!=null){
                      SettingCubit.get(context).changePassword(CacheHelper.getData(key: "email"),oldPasswordController.text, newPasswordController.text);

                    }
                  }
                }, text: "Update".tr),
              ),
            ),

            if (state is ChangeLoadPassWord)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: CircularProgressIndicator(color: AppColor.primaryColor,),
                ),
              ),
          ],
        );
      },
    );
  }
}
