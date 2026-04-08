import 'package:flutter/material.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/drawer/address/edit_address.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';

import '../../Model/addressModel.dart' show AddressModel;

Widget buildMenuItemAddress({ required AddressModel address,required context
  }) {
  String image;
  if(address.labelAs=="home"){
    image="assets/images/home.png";
  }
  else if(address.labelAs=="work"){
    image="assets/images/work.png";
  }
  else{
    image="assets/images/addresses.png";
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
            EditAddress(idAddress:address.id.toString(),address:"${address.lat}, ${address.lng}",appartment:address.appartment,labelAs: address.labelAs)
                ,context: context);
            print(address.id.toString());
          },
            child: Image.asset("assets/images/editicon.png",)),
        SizedBox(width: 10,),
        Visibility(
          visible: CacheHelper.getData(key: "role")!="chef",
          child: GestureDetector(
              onTap:  () {
                DrawerCubit.get(context).deleteAddress(addressId: address.id);
              },
              child: Image.asset("assets/images/deleteicon.png",)),
        ),


      ],
    ),
    subtitle: Text(address.appartment.toString(), style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorProfile,fontWeight: FontWeight.normal)),



  );
}