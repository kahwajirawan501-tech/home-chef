import 'package:flutter/material.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/drawer/address/edit_address.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';

import '../../Model/addressModel.dart' show AddressModel;

Widget buildMenuItemAddress({ required AddressModel address,required context
  }) {
  String image;
  if(address.labelAs=="Home"){
    image="assets/images/home.png";
  }
  else if(address.labelAs=="Work"){
    image="assets/images/work.png";
  }
  else{
    image="assets/images/home.png";
  }
  return ListTile(
    leading: Image(image:AssetImage(image)),
    title: Row(
      children: [

        Text(address.labelAs.toString(), style: AppTextStyles.bodyTextStyle),
        Spacer(),
        GestureDetector(//editicon.png
          onTap: () {
            navigateTo(widget:
            EditAddress(address: address.address,appartment:address.appartment,labelAs: address.labelAs,)
                ,context: context);
          },
            child: Image.asset("assets/images/editicon.png",)),
        SizedBox(width: 10,),
        GestureDetector(
            onTap:  () {
              DrawerCubit.get(context).deleteAddress(addressId: address.id);
            },
            child: Image.asset("assets/images/deleteicon.png",)),


      ],
    ),
    subtitle: Text(address.address.toString(), style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorProfile,fontWeight: FontWeight.normal)),



  );
}