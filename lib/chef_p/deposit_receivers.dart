import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/chef_p/DepositReceiversAdd.dart';
import 'package:home_chef/chef_p/DepositReceiversEditDeposit.dart';
import 'package:home_chef/chef_p/cubit/cubit.dart';
import 'package:home_chef/chef_p/cubit/states.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/build_menu_section_component.dart';
import 'package:home_chef/user_screen/component/row_image_and_text.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/personal_info/edit_profile.dart';

class DepositReceiversScreen extends StatefulWidget {
  const DepositReceiversScreen({super.key});

  @override
  State<DepositReceiversScreen> createState() => _DepositReceiversScreenState();
}

class _DepositReceiversScreenState extends State<DepositReceiversScreen> {
  @override
  void initState() {
    super.initState();
    // تحميل البيانات أول مرة
     DepositReceiversCubit.get(context).getDepositReceivers();
  }
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DepositReceiversCubit, DepositReceiversStates>(

      listener: (context, state) {
        if(state is DeleteDepositReceiversSuccessState){
          DepositReceiversCubit.get(context).getDepositReceivers();
        }


        else if(state is DeleteDepositReceiversErrorState){
          showToast(text:"The account was not deleted successfully.".tr, state: ToastStates.EROOR);

        }
      },
      builder: (context, state) => Stack(children: [
        Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Deposit Receivers".tr,style: AppTextStyles.searchTextStyle,),
                ],
              ), context: context,
              leadingWidget: Builder(

                  builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                    Navigator.pop(context);
                  },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                    Navigator.pop(context);
                  },):Text("")
              ),

              visibleRight: true),


          body: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical:16.h ),
            child: Column(
              children: [
                Expanded(

                  child: ListView.separated(
                  itemBuilder:(context, index) =>
                      Stack(
                        children: [
                          buildMenuSection(items:[
                                    buildMenuItem(
                                    image: "assets/images/personalInfo.png",
                                        title:"Full Name".tr,onTap: () {},
                                        subtitle:DepositReceiversCubit.get(context).deposit[index].fullName!,
                                        isSubtitle: true,isTrailing: false,),
                                    buildMenuItem(image: "assets/images/user.png",title:  "Method".tr,onTap:  () {}
                                        ,subtitle:DepositReceiversCubit.get(context).deposit[index].method!
                                        ,isSubtitle: true,isTrailing: false),
                                    buildMenuItem(image: "assets/images/phone.png",title:  "Phone Number".tr,onTap:() {}

                                        ,subtitle: DepositReceiversCubit.get(context).deposit[index].contactNumber!,isSubtitle: true,isTrailing: false),

                                    ]),
                          PositionedDirectional(
                            top: 10.h,   // بدل 10 ثابتة
                            end: 10.w,
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
   navigateTo(context: context,widget: EditeDepositReceivers
  (fullName: DepositReceiversCubit.get(context).deposit[index].fullName!,
    method: DepositReceiversCubit.get(context).deposit[index].method!,
    phoneNumber: DepositReceiversCubit.get(context).deposit[index].contactNumber!,
   idDeposit: DepositReceiversCubit.get(context).deposit[index].sId!,)
);
                                  },
                                  child: Image.asset("assets/images/editicon.png", width: 24.w),
                                ),
                                SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () {
                                    DepositReceiversCubit.get(context).DeleteDepositReceivers(idDeposit:DepositReceiversCubit.get(context).deposit[index].sId!);
                                  },
                                  child: Image.asset("assets/images/deleteicon.png", width: 24.w),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      itemCount: DepositReceiversCubit.get(context).deposit.length,
                      separatorBuilder:(context, index) => SizedBox(height: 8.h,) ,
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(16.0),
            child: button(onPressed: () {
              navigateTo(widget: AddDepositReceiversScreen(),context: context);

            }, text: "Add new Deposit".tr),
          ),
        ),
        if (state is GetDepositReceiversLoadingState||state is DeleteDepositReceiversLoadingState)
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

