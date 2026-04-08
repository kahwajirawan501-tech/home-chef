import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/addressModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/continue.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';
import 'package:home_chef/user_screen/cart/edit_my_cart.dart';
import 'package:home_chef/user_screen/component/Dropdown_Address.dart';
import 'package:home_chef/user_screen/component/Dropdown_Component.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/buildDepositOrder.dart';
import 'package:home_chef/user_screen/component/cart_item_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';

class MyCartForDeposit extends StatefulWidget {
  final int? depositThreshold;
  const MyCartForDeposit({super.key,  this.depositThreshold});

  @override
  State<MyCartForDeposit> createState() => _MyCartForDepositState();
}

class _MyCartForDepositState extends State<MyCartForDeposit> {
  @override
  void initState() {
    super.initState();
    CartCubit.get(context).getDepositOrderForPaymentReceiptRaised();
  }
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<CartCubit,CartStates>(
      listener:(context, state) {
if(state is DepositForOkyOrderErrorState){
  showToast(text: state.error, state: ToastStates.SUCCESS);
}
      } ,
      builder:(context, state) => WillPopScope(

      onWillPop: () async {

          // الانتقال إلى السلة بدل الرجوع
          navigateTo(context: context,widget: HomeScreen1());
          CartCubit.get(context).cartList.clear();
          return false; // لا ترجع، لأننا انتقلنا يدويًا

        },
        child: Stack(
          children: [
            Scaffold(
              backgroundColor:AppColor.backgroundColorBlack,
              appBar:
              appbar(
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
                      navigateAndFinish(context: context,widget: HomeScreen1());

                    },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white
                      ,):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                      navigateAndFinish(context: context,widget: HomeScreen1());
                    },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white):Text("")
                ),

                visibleRight:false,),
              body:
              ConditionalBuilder(
                condition:state is! DepositForOkyOrderLoadingState ,
                  builder:(context) => CartCubit.get(context).
                  cartListDepositThreshold.isNotEmpty?
                  RefreshIndicator(
                    color: AppColor.primaryColor,
                    onRefresh: () async {
                      // استدعاء الدالة عند السحب للأسفل
                      await CartCubit.get(context)
                          .getDepositOrderForPaymentReceiptRaised();
                    },
                    child: buildDepositOrdersList(
                        ordersItem:CartCubit.get(context).cartListDepositThreshold  ,isEdite: false),
                  ):
          Center(child: Text("No request has been added to the wallet.".tr,style:AppTextStyles.buttonTextStyle,)) ,
                  fallback: (context) =>SizedBox() ,
              )




            ),
            if (state is DepositForOkyOrderLoadingState||state is PutImageForDepositLoadStateStates||state is PostImageAsFileForDepositLoadStateStates)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: CircularProgressIndicator(color: AppColor.primaryColor,),
                ),
              ),
          ],
        ),
      ) ,
    );
  }



}
