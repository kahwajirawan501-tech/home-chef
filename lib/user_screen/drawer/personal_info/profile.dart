import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/splash_screen/cubit/states.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_menu_section_component.dart';
import 'package:home_chef/user_screen/component/row_image_and_text.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/personal_info/edit_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // تحميل البيانات أول مرة
    //SplashCubit.get(context).getInformationUserById(idChef: idUser.toString(), role: roleUser.toString());
  }
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SplashCubit, SplashStates>(

      listener: (context, state) {

      },
      builder: (context, state) => Stack(children: [
        Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Personal Info".tr,style: AppTextStyles.searchTextStyle,),
                ],
              ), context: context,
              leadingWidget: Builder(

                  builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                    Navigator.pop(context);
                  },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                    Navigator.pop(context);
                  },):Text("")
              ),
              childActionsLeftPortrait:GestureDetector(
                onTap: () {
                  navigateTo(context: context,widget: EditeProfile());
                },
                child: Text("EDIT".tr,style:
                AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
                  decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
                ),),
              ),
              childActionsLeftLandscape:GestureDetector(
                onTap: () {
                  navigateTo(context: context,widget: EditeProfile());
                },
                child: Text("EDIT".tr,style:
                AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
                  decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
                ),),
              ),
              visibleRight: false),


          body: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical:16.h ),
            child: Column(
              children: [
                rowImageAndText(image:"", title: CacheHelper.getData(key: "fullName"),

                    subTitle:CacheHelper.getData(key: "role")=="user" ?bioUser.toString():" "),

                SizedBox(height: 20.h,),
                Expanded(

                  child: ListView(


                    children: [
                      buildMenuSection(items:[

                        buildMenuItem(
                            image: "assets/images/personalInfo.png",
                            title:"Full Name".tr,onTap: () {},
                            subtitle: CacheHelper.getData(key: "fullName")
                            ,isSubtitle: true,isTrailing: false),
                        buildMenuItem(image: "assets/images/email.png",title:  "Email".tr,onTap:  () {}
                            ,subtitle:CacheHelper.getData(key: "email")??""
                            ,isSubtitle: true,isTrailing: false),
                        buildMenuItem(image: "assets/images/phone.png",title:  "Phone Number".tr,onTap:() {},subtitle: phoneNumberUser??"408-841-0926",isSubtitle: true,isTrailing: false),

                      ]),

                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        if (state is UserInformationByIdLoadingState)
          Container(
            color: Colors.black.withOpacity(0.3),
            child: Center(
              child: CircularProgressIndicator(color: AppColor.primaryColor,),
            ),
          ),
      ],),
    );
  }
}

