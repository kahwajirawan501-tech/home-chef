import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/local_controller.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/box.dart';


class Language extends StatefulWidget {
  const Language({Key? key}) : super(key: key);

  @override
  State<Language> createState() => _LanguageState();
}

class _LanguageState extends State<Language> {
  int _value=1;

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    //MyLocalController controllerLang =Get.find();
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: appbar(
        orientation: orientation,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Languages".tr, style: AppTextStyles.searchTextStyle),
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
                      height: 80,
                      widget:Padding(
                        padding: const EdgeInsets.only(left: 12,top:12,bottom:12 ),
                        child: Row(
                          children: [
                            Image.asset("assets/images/Arabic.png"),
                            const SizedBox(width: 12,),
                            Text("Arabic".tr,style: TextStyle(

                            ),),
                            Spacer(),

                            Radio(
                              activeColor: AppColor.primaryColor,
                              value: 1,
                              groupValue: _value,
                              onChanged: (value) {
                                setState(() {
                                  print(_value);
                                  _value = value as int;
                                 // إضافة استدعاء الدالة هنا
                                });
                              },
                            )
                          ],
                        ),
                      ),),
                    const SizedBox(height: 12,),
                    Box(
                      borderRadius: BorderRadius.circular(12),
                      height: 80,
                      widget:Padding(
                        padding: const EdgeInsets.only(left: 12,top: 12,bottom:12 ),
                        child: Row(
                          children: [
                            Image.asset("assets/images/English.png"),
                            const SizedBox(width: 12,),
                            Text("English".tr,style: TextStyle(

                            ),),
                            Spacer(),
                            Radio(
                              activeColor: AppColor.primaryColor,
                              value: 2,
                              groupValue: _value,
                              onChanged: (value) {
                                setState(() {
                                  print(_value);
                                  _value = value as int;
                                  // إضافة استدعاء الدالة هنا
                                });
                              },
                            )

                          ],
                        ),
                      ),),

                  ],

                ),
              ),
            ),
          ),

        ],

      ) ,
      bottomNavigationBar: Padding(

        padding: const EdgeInsets.all(16.0),

        child:button(

          onPressed:(){
            setState(() {
              if (_value == 1) {
                //controllerLang.changeLang("ar");
              } else {
                // controllerLang.changeLang("en");
              }
            });
          },
          text:"Save".tr,
        )
      ),
    );
  }
}
