import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/CartMealModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/continue.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';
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

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<CartCubit,CartStates>(
      listener: (context, state) {
      if(state is CartRemoveSuccessState){
         if(CartCubit.get(context).cartList.isEmpty){
           Navigator.pop(context);
         }
      }
      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
              backgroundColor:AppColor.backgroundColorBlack,
              appBar:appbar(
                color: AppColor.backgroundColorBlack,
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Cart".tr,style: AppTextStyles.searchTextStyle.copyWith(color:Colors.white),),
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
                    Navigator.pop(context);                  },
                  child: Text("DONE".tr,style:
                  AppTextStyles.bodyTextStyle.copyWith(color: Colors.green,
                    decoration: TextDecoration.underline,decorationColor: Colors.green,
                  ),),
                ) ,
                childActionsLeftLandscape: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);                  },
                  child: Text("DONE".tr,style:
                  AppTextStyles.bodyTextStyle.copyWith(color: Colors.green,
                    decoration: TextDecoration.underline,decorationColor: Colors.green,
                  ),),
                ),

                visibleRight: false),
              body: buildOrdersList(ordersItem: CartCubit.get(context).cartList,isEdite: true ),



          ),
          if (state is CartRemoveLoadingState)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor,),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildOrdersList({
    required List<CartMealModel> ordersItem,
    required bool isEdite,

  }) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.w),
      itemCount: ordersItem.length,
      itemBuilder: (context, index) {
        final order = ordersItem[index];
        return Column(
          children: [
            _buildOrderCard(order,isEdite,index),
            SizedBox(height: 16.h),
          ],
        );
      },
    );
  }

  Widget _buildOrderCard(CartMealModel order,isEdite,index

      ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      elevation: 0.0,
      color: AppColor.backgroundColorBlack,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(borderRadius: BorderRadius.circular(16.r),
                child:
                order.photos!.isNotEmpty&&  order.photos![0].isNotEmpty ?
                Image.network("$api${order.photos![0]}",fit:BoxFit.cover ,height: 120.h,width: 110.w, errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    "assets/images/Image.png",
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  );
                },):
                Image.asset("assets/images/Image.png",fit:BoxFit.cover ,height: 120.h,width: 110.w,),

              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Text(order.name.toString(), style: AppTextStyles.searchTextStyle.
                        copyWith(color: AppColor.backgroundColor)),
                        Spacer(),
                        Visibility(
                            visible: isEdite,
                            child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    CartCubit.get(context).removeMealFromCart(index);


                                  });
                                },
                                child: Icon(Icons.close,color: AppColor.primaryColor,))),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Text(order.totalPrice.toString(),style: AppTextStyles.searchTextStyle.copyWith
                      (color: AppColor.backgroundColor,fontWeight: FontWeight.bold)),
                    Row(

                      children: [
                        Spacer(),
                        Counter(
                          color: AppColor.backgroundColorBlack,
                          text: order.quantity.toString(),
                          onTapMin:() {
                            if (order.quantity! > 1) {
                              int? oldQuantity=order.quantity;
                              int?oldTotalPrice=order.totalPrice;
                              int ?newQuantity;
                              int?newTotalPrice;
                              setState(() {
                                newQuantity=(oldQuantity!)-1;
                                newTotalPrice = oldTotalPrice!-order.price! ;
                                CartCubit.get(context).updateMealQuantity
                                  (index: index, newQuantity: newQuantity!, newTotalPrice: newTotalPrice!);
                              });

                            }
                          } ,onTapAdd: () {
                          setState(() {
                            int? oldQuantity=order.quantity;
                            int?oldTotalPrice=order.totalPrice;
                            int ?newQuantity;
                            int?newTotalPrice;
                            setState(() {
                              newQuantity=(oldQuantity!)+1;
                              newTotalPrice = oldTotalPrice!+order.price! ;
                              CartCubit.get(context).updateMealQuantity
                                (index: index, newQuantity: newQuantity!, newTotalPrice: newTotalPrice!);
                            });

                          });
                        },


                        )
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),

        ],
      ),
    );
  }
}
