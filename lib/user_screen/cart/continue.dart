import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

import 'cubit/cubit.dart' show CartCubit;

class Continue extends StatefulWidget {
  const Continue({super.key});

  @override
  State<Continue> createState() => _ContinueState();
}

class _ContinueState extends State<Continue> {
  var address=TextEditingController();
  var date=TextEditingController();
  var hour=TextEditingController();

  List<String>deliveryType=[
    "PickUp",
    "delivery"
  ];
  List<String>stateType=[
    "direct",
    "notdirect"
  ];

  int _selectedIndexDelivery=-1;
  int _selectedIndexState=-1;
  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:  EdgeInsets.symmetric(horizontal:32.w),
      child: Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        backgroundColor: AppColor.backgroundColor,
        child: SingleChildScrollView(
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 12.0.w,vertical: 12.0.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Delivery Address", style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                    Container(
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        color: HexColor("#ECF0F4"),
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: IconButton(
                          icon:  Icon(Icons.close,size:20.spMin ,),
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ),

                  ],),

                SizedBox(height: 16.h,),
                SizedBox(
                  height: 40.h,

                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                    itemBuilder: (context, index) =>GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedIndexDelivery = index; // تحديد العنصر عند الضغط عليه
                          });
                        },
                        child: _deliveryTypeChip(deliveryType[index], context,isSelected: _selectedIndexDelivery == index)) ,
                    itemCount: deliveryType.length,
                  ),
                ),
                SizedBox(height: 16.h,),
                Text("State", style: AppTextStyles.buttonTextStyle.copyWith
                  (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                SizedBox(height: 16.h,),
                SizedBox(
                  height: 40.h,

                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                    itemBuilder: (context, index) =>GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedIndexState = index; // تحديد العنصر عند الضغط عليه
                          });
                        },
                        child: _deliveryTypeChip(stateType[index], context,isSelected: _selectedIndexState == index)) ,
                    itemCount: stateType.length,
                  ),
                ),

                SizedBox(height: 16.h,),
                Visibility(
                  visible: _selectedIndexState==1,
                  child: Row(

                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: defaultTextFieldLog(
                          controller: date,
                          type: TextInputType.text,
                          hint: "Date",
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "date must not be empty";
                            }

                            return null;
                          },
                        ),
                      ),
                      SizedBox(width: 8.w,),
                      Expanded(
                        child: defaultTextFieldLog(
                          controller: hour,
                          type: TextInputType.emailAddress,
                          hint: "Hour",
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "hour must not be empty";
                            }

                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.h,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Delivery Address", style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.hintColor3,fontWeight: FontWeight.normal)),


                  ],),

                SizedBox(height: 16.h,),
                defaultTextFieldLog(
                  controller: address,
                  type: TextInputType.emailAddress,
                  hint: "2118 Thornridge Cir. Syracusem",
                  validate: (String? value) {
                    if (value!.isEmpty) {
                      return "address must not be empty";
                    }
                    if (!value.endsWith('@gmail.com')) {
                      return "address must end with @gmail.com";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("TOTAL :", style: AppTextStyles.buttonTextStyle.copyWith
                      (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                    SizedBox(width: 4.w,),
                    Text(CartCubit.get(context).returnTotalPriceForAllMeals().toString(),style: AppTextStyles.headingLargeStyle.copyWith(
                        color: AppColor.textColorSearch,fontWeight: FontWeight.normal),),

                  ],),
                SizedBox(height: 16.h,),
                Padding(
                  padding: const EdgeInsets.symmetric( horizontal: 16),
                  child: button(onPressed: () {

                  }, text: "Order"),
                )

              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _deliveryTypeChip(String label,context ,{bool isSelected = false}) {
    return Container(
      margin:  EdgeInsets.only(
        right: Directionality.of(context) == TextDirection.rtl ? 10.0 .w: 0.0.w, // Arabic (RTL)
        left: Directionality.of(context) == TextDirection.ltr ? 10.0.w : 0.0.w,
      ),
      padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(

        color: isSelected ? AppColor.primaryColor : AppColor.boxColors,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: HexColor("#D9D9D9")),
      ),
      child: Text(label, style: AppTextStyles.bodyTextStyle.copyWith(color:isSelected?AppColor.backgroundColor: AppColor.textColor1)),
    );}

}
