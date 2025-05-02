import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/cartModels.dart';

class Continue extends StatefulWidget {
  const Continue({super.key});

  @override
  State<Continue> createState() => _ContinueState();
}

class _ContinueState extends State<Continue> {
  var address=TextEditingController();

  final List<CartModel> order = [
    CartModel(title: 'pizza calzone european', price: '\$35.25', items: '3 '),
    CartModel(title: 'McDonald', price: '\$40.15', items: '1'),
    CartModel(title: 'Starbucks', price: '\$10.20', items: '1'),
  ];
  @override
  Widget build(BuildContext context) {

    return Dialog(

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
      backgroundColor: AppColor.backgroundColor,
      child: SingleChildScrollView(

        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 24.0.h),
          child: Container(

            decoration: BoxDecoration(
                color: AppColor.backgroundColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r),topRight: Radius.circular(30.r))

            ),
            child: SingleChildScrollView(

              child: Column(
                mainAxisSize: MainAxisSize.min,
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
                      Text("\$99",style: AppTextStyles.headingLargeStyle.copyWith(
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
      ),
    );
  }
}
