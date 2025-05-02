
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_address_component.dart';
import 'package:home_chef/user_screen/component/build_menu_section_component.dart';
import 'package:home_chef/user_screen/drawer/address/add_new_address.dart';
import 'package:home_chef/user_screen/drawer/address/addressModel.dart';
import 'package:home_chef/user_screen/drawer/address/edit_address.dart';

class MyAddress extends StatefulWidget {
  const MyAddress({super.key});

  @override
  State<MyAddress> createState() => _MyAddressState();
}

class _MyAddressState extends State<MyAddress> {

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
              Text('My Address',style: AppTextStyles.searchTextStyle,),

            ],
          ), context: context,
          leadingWidget: Builder(

              builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                Navigator.pop(context);
              },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                Navigator.pop(context);

              },):Text("")
          ),
          visibleRight: false),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.0.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView.separated(

                           itemCount: address.length,
                           itemBuilder: (context, index) =>buildMenuSection(items:[ buildMenuItemAddress(address: address[index],context: context
              )]) ,
                separatorBuilder: (context, index) =>SizedBox(height: 4.h,) ,
              ),
            ),
            button(onPressed: () {
              navigateTo(widget: AddNewAddress(),context: context);

            }, text: "Add new address"),
            SizedBox(height: 16,)
         ]

        ),
      ),
    );
  }


}


