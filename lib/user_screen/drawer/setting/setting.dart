import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/box.dart';
import 'package:home_chef/user_screen/drawer/languages/language.dart';
import 'package:home_chef/user_screen/drawer/setting/password.dart';



class Setting extends StatefulWidget {
  const Setting({Key? key}) : super(key: key);

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {

  bool isNotificationSwitched = false;
 bool isDartModeSwitched=false;

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,

      appBar: appbar(
        orientation: orientation,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Setting".tr, style: AppTextStyles.searchTextStyle),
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
      body:Stack(

        children: [
          Container(
            color:AppColor.backgroundColor ,
            height: double.infinity,
            width: double.infinity,
            child:  SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Box(
                      borderRadius: BorderRadius.circular(12),
                      height: 60,
                      widget:Padding(
                        padding: const EdgeInsets.all( 12),
                        child: Row(
                          children: [
                            Image.asset("assets/images/notification1.png"),
                            const SizedBox(width: 12,),
                            Text("Notification".tr,style: AppTextStyles.textFieldStyle,),
                            Spacer(),
                            Transform.scale(
                              scale: 0.7,
                              child: Switch(
                                materialTapTargetSize: MaterialTapTargetSize.padded, // تغيير حجم العرض

                                value: isNotificationSwitched,
                                onChanged: (value) {
                                  setState(() {
                                    isNotificationSwitched = value;
                                  });
                                },

                                thumbColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                                  if (!isNotificationSwitched) {
                                    return AppColor.textColor2; // لون الدائرة في حالة الإيقاف
                                  }
                                  return AppColor.primaryColor;; // لون الدائرة في حالة التشغيل
                                }),
                                //overlayColor: MaterialStateProperty.all(Colors.transparent), // إزالة الخط الغامق
                                trackColor:MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                                  if (!isNotificationSwitched) {
                                    return AppColor.boxColors; // لون لحشو في حالة الإيقاف
                                  }
                                  return Colors.white; // لون لحشو في حالة التشغيل
                                }),//لون الداخل
                                trackOutlineColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                                  if (!isNotificationSwitched) {
                                    return AppColor.textColor2; // لون لخط في حالة الإيقاف
                                  }
                                  return  AppColor.primaryColor; // لون لخط في حالة التشغيل
                                }),
                              ),
                            ),

                          ],
                        ),
                      ),),//Notification
                    const SizedBox(height: 12,),
                    // Box(
                    //   borderRadius: BorderRadius.circular(12),
                    //   height: 60,
                    //   widget:Padding(
                    //     padding: const EdgeInsets.all( 12),
                    //     child: Row(
                    //       children: [
                    //         Image.asset("assets/images/Subtract.png"),
                    //         const SizedBox(width: 12,),
                    //         Text("Dark mode".tr,style: AppTextStyles.textFieldStyle,),
                    //         Spacer(),
                    //         Transform.scale(
                    //           scale: 0.7,
                    //           child: Switch(
                    //             materialTapTargetSize: MaterialTapTargetSize.padded, // تغيير حجم العرض
                    //
                    //             value: isDartModeSwitched,
                    //             onChanged: (value) {
                    //               setState(() {
                    //                 isDartModeSwitched = value;
                    //               });
                    //             },
                    //
                    //             thumbColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                    //               if (!isDartModeSwitched) {
                    //                 return AppColor.textColor2; // لون الدائرة في حالة الإيقاف
                    //               }
                    //               return AppColor.primaryColor;; // لون الدائرة في حالة التشغيل
                    //             }),
                    //             //overlayColor: MaterialStateProperty.all(Colors.transparent), // إزالة الخط الغامق
                    //             trackColor:MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                    //               if (!isDartModeSwitched) {
                    //                 return AppColor.boxColors; // لون لحشو في حالة الإيقاف
                    //               }
                    //               return Colors.white; // لون لحشو في حالة التشغيل
                    //             }),//لون الداخل
                    //             trackOutlineColor: MaterialStateProperty.resolveWith<Color?>((Set<MaterialState> states) {
                    //               if (!isDartModeSwitched) {
                    //                 return AppColor.textColor2; // لون لخط في حالة الإيقاف
                    //               }
                    //               return  AppColor.primaryColor; // لون لخط في حالة التشغيل
                    //             }),
                    //           ),
                    //         ),
                    //
                    //       ],
                    //     ),
                    //   ),),
                    // const SizedBox(height: 12,),

                    Box(
                      borderRadius: BorderRadius.circular(12),
                      height: 60,
                      widget:Padding(
                        padding: const EdgeInsets.all( 12),
                        child: Row(
                          children: [
                            Image.asset("assets/images/language.png",width: 18,height: 18,),
                            const SizedBox(width: 12,),
                            Text("Languages".tr,style: AppTextStyles.textFieldStyle,),

                            Spacer(),
                            IconButton(
                              onPressed:() {
                                navigateTo(context: context,widget: Language());
                              }, icon:Icon(Icons.arrow_forward_ios_outlined),
                              color: AppColor.textColor2,iconSize: 12,)

                          ],
                        ),
                      ),),//Password
                    const SizedBox(height: 12,),

                    Box(
                      borderRadius: BorderRadius.circular(12),
                      height: 60,
                      widget:Padding(
                        padding: const EdgeInsets.all( 12),
                        child: Row(
                          children: [
                            Image.asset("assets/images/IconDartLight.png"),
                            const SizedBox(width: 12,),
                          Text("Password".tr,style: AppTextStyles.textFieldStyle,),

                            Spacer(),
                            IconButton(
                              onPressed:() {
                                navigateTo(context: context,widget: PassWordScreen());
                              }, icon:Icon(Icons.arrow_forward_ios_outlined),
                              color: AppColor.textColor2,iconSize: 12,)

                          ],
                        ),
                      ),),//Password


                  ],

                ),
              ),

            ),
          ),

        ],
      ) ,
    );
  }
}
