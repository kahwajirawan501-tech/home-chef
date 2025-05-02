import 'package:flutter/material.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/drawer/address/edit_address.dart';

Widget buildMenuItemAddress({ required Map<String, dynamic> address,required context
  }) {

  return ListTile(
    leading: Image(image:AssetImage(address["icon"])),
    title: Row(
      children: [

        Text(address["name"], style: AppTextStyles.bodyTextStyle),
        Spacer(),
        GestureDetector(//editicon.png
          onTap: () {
            navigateTo(widget: EditAddress(),context: context);
          },
            child: Image.asset("assets/images/editicon.png",)),
        SizedBox(width: 10,),
        GestureDetector(
            onTap:  () {
             // navigateTo(widget: EditAddress(),context: context);
            },
            child: Image.asset("assets/images/deleteicon.png",)),


      ],
    ),
    subtitle: Text(address["address"], style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorProfile,fontWeight: FontWeight.normal)),



  );
}