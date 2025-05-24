import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_menu_section_component.dart';
import 'package:home_chef/user_screen/component/row_image_and_text.dart';
import 'package:home_chef/user_screen/drawer/personal_info/edit_profile.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: appbar(orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Personal Info',style: AppTextStyles.searchTextStyle,),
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
            child: Text("EDIT",style:
            AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
              decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
            ),),
          ),
          childActionsLeftLandscape:GestureDetector(
          onTap: () {
    navigateTo(context: context,widget: EditeProfile());
    },
      child: Text("EDIT",style:
      AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
        decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
      ),),
    ),
          visibleRight: false),


      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical:16.h ),
        child: Column(
          children: [
            rowImageAndText(image: 'assets/images/profile.png', title: nameUser.toString(),
                subTitle: bioUser.toString()),

            SizedBox(height: 20.h,),
            Expanded(

              child: ListView(


                children: [
                  buildMenuSection(items:[

                    buildMenuItem(
                      image: "assets/images/personalInfo.png",
                      title:"Full Name",onTap: () {},
                      subtitle: nameUser.toString(),isSubtitle: true,isTrailing: false),
                    buildMenuItem(image: "assets/images/email.png",title:  "Email",onTap:  () {},subtitle:emailUser.toString(),isSubtitle: true,isTrailing: false),
                    buildMenuItem(image: "assets/images/phone.png",title:  "Phone Number",onTap:() {},subtitle: phoneNumberUser??"408-841-0926",isSubtitle: true,isTrailing: false),

                  ]),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

