import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/chef_p/cubit/cubit.dart';
import 'package:home_chef/chef_p/cubit/states.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';


class EditeDepositReceivers extends StatefulWidget {
 final String fullName;
 final String method;
 final String phoneNumber;
 final String idDeposit;
  const EditeDepositReceivers({super.key, required this.fullName, required this.method, required this.phoneNumber, required this.idDeposit});

  @override
  State<EditeDepositReceivers> createState() => _EditeDepositReceiversState();
}

class _EditeDepositReceiversState extends State<EditeDepositReceivers> {
  var fullName=TextEditingController();

  var phoneNumber=TextEditingController();

  var method=TextEditingController();


  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      setState(() {
        fullName.text = widget.fullName ?? "";
        phoneNumber.text=widget.phoneNumber??"";
        method.text=widget.method??"";
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DepositReceiversCubit,DepositReceiversStates>(
      listener: (context, state) {
        if(state is UpdateDeleteDepositReceiversSuccessState){
      DepositReceiversCubit.get(context).getDepositReceivers();
      Navigator.pop(context);
        }


        else if(state is UpdateDeleteDepositReceiversErrorState){
          showToast(text:"The account has not been updated successfully.".tr, state: ToastStates.EROOR);

        }
      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
            backgroundColor: AppColor.backgroundColor,
            appBar:
            appbar(
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Edit Deposit Receivers".tr,style: AppTextStyles.searchTextStyle,),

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
              padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical:16.h ),
              child: SingleChildScrollView(

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                        "FullName".tr,
                        style:AppTextStyles.textFieldStyle ),
                    SizedBox(height: 16.h,),
                    defaultTextFieldLog(
                      controller: fullName,
                      type: TextInputType.text,
                      hint: "Vishal Khadok",
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "name must not be empty".tr;
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 16.h,),
                    Text(
                        "Method".tr,

                        style:AppTextStyles.textFieldStyle ),
                    SizedBox(height: 16.h,),
                    defaultTextFieldLog(
                      controller: method,
                      type: TextInputType.text,
                      hint: "...".tr,
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "Method must not be empty".tr;
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 16.h,),
                    Text(
                        "Phone Number".tr,
                        style:AppTextStyles.textFieldStyle ),
                    SizedBox(height: 16.h,),
                    defaultTextFieldLog(
                      controller: phoneNumber,
                      type: TextInputType.number,
                      hint: "0-981-538-189",
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "number must not be empty".tr;
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 16.h,),


                  ],

                ),
              ),
            ),
            bottomNavigationBar: Padding(
              padding: const EdgeInsets.all(16.0),
              child: button(
                  onPressed: () {
                    DepositReceiversCubit.get(context).updateDepositReceivers(
                      idDeposit: widget.idDeposit,
    fullName: fullName.text,
    method: method.text,
    phoneNumber: phoneNumber.text
);
              }, text: "Update".tr),
            ),
          ),
          if (state is UpdateDepositReceiversLoadingState)
            Container(
              color: Colors.black.withOpacity(0.2),
              child: Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor,),
              ),
            ),
        ],
      ),
    );
  }

}
