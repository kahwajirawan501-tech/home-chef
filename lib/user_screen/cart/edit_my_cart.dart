import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/cartModels.dart';
import 'package:home_chef/user_screen/cart/continue.dart';
import 'package:home_chef/user_screen/cart/edit_my_cart.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/cart_item_component.dart';

class EditeMyCart extends StatefulWidget {
  const EditeMyCart({super.key});

  @override
  State<EditeMyCart> createState() => _EditeMyCartState();
}

class _EditeMyCartState extends State<EditeMyCart> {
  var address=TextEditingController();

  final List<CartModel> order = [
    CartModel(title: 'pizza calzone european', price: '\$35.25', items: '3 '),
    CartModel(title: 'McDonald', price: '\$40.15', items: '1'),
    CartModel(title: 'Starbucks', price: '\$10.20', items: '1'),
  ];
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
        backgroundColor:AppColor.backgroundColorBlack,
        appBar:appbar(
          color: AppColor.backgroundColorBlack,
          orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Cart',style: AppTextStyles.searchTextStyle.copyWith(color:Colors.white),),
            ],
          ), context: context,
          leadingWidget: Builder(

              builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                Navigator.pop(context);
              },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white
                ,):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                Navigator.pop(context);
              },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white):Text("")
          ),
          childActionsLeftPortrait: GestureDetector(
            onTap: () {
              navigateTo(context: context,widget: EditeMyCart());
            },
            child: Text("DONE",style:
            AppTextStyles.bodyTextStyle.copyWith(color: Colors.green,
              decoration: TextDecoration.underline,decorationColor: Colors.green,
            ),),
          ) ,
          childActionsLeftLandscape: GestureDetector(
            onTap: () {
              navigateTo(context: context,widget: EditeMyCart());
            },
            child: Text("DONE",style:
            AppTextStyles.bodyTextStyle.copyWith(color: Colors.green,
              decoration: TextDecoration.underline,decorationColor: Colors.green,
            ),),
          ),
          childActionsRightLandscape: GestureDetector(
            onTap: () {
              showDialog(
                barrierColor: HexColor("#646982").withOpacity(0.7),
                // <-- لون الخلفية الشفافة

                context: context,
                builder: (context) => Continue(),
              );              },
            child: Text("Continue",style:
            AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
              decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
            ),),
          ),
          visibleRight:orientation==Orientation.landscape? true:false,),
        body: buildOrdersList(ordersItem: order ),
        bottomNavigationBar:orientation == Orientation.portrait? Container(

          decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r),topRight: Radius.circular(30.r))

          ),
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.0.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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
        ):SizedBox()


    );
  }


}
