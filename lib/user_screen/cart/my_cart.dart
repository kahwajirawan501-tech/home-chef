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
import 'package:home_chef/user_screen/cart/cartForDepositInHome.dart';
import 'package:home_chef/user_screen/cart/continue.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';
import 'package:home_chef/user_screen/cart/edit_my_cart.dart';
import 'package:home_chef/user_screen/cart/showDialog.dart';
import 'package:home_chef/user_screen/cart/utils.dart';
import 'package:home_chef/user_screen/component/Dropdown_Address.dart';
import 'package:home_chef/user_screen/component/Dropdown_Component.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/cart_item_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/home/homeScreen.dart';

class MyCart extends StatefulWidget {

  final int? depositThreshold;
  final int ?depositPercentage;
  const MyCart({super.key,  this.depositThreshold, this.depositPercentage});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  AddressModel? selectedAddress;
  var date=TextEditingController();
  var hour=TextEditingController();
  TimeOfDay? selectedTime;

  int _selectedIndexDelivery=-1;
  int _selectedIndexState=-1;
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    final drawerCubit = DrawerCubit.get(context);

    bool hasNotDirect = CartCubit.get(context)
        .cartList
        .any((meal) => meal.notdirect == true);

    return BlocConsumer<CartCubit,CartStates>(
      listener:(context, state) {
        if (state is OrderSuccessState) {
          showToast(text: "The order has been sent, please wait for a notification from the chef.".tr, state: ToastStates.SUCCESS);
          navigateAndFinish(widget: MyCartForDeposit(),context: context);

        } else if (state is OrderErrorState) {
          // showToast(text: "Failed in the request".tr, state: ToastStates.SUCCESS);
          showToast(text: state.error.toString(), state: ToastStates.SUCCESS);

        }
      } ,
      builder:(context, state) => WillPopScope(
        onWillPop: () async {
          if (CartCubit.get(context).cartList.isEmpty) {
            return true; // رجوع عادي
          } else {
            // الانتقال إلى السلة بدل الرجوع
            navigateTo(context: context,widget: HomeScreen1());
           CartCubit.get(context).cartList.clear();
            return false; // لا ترجع، لأننا انتقلنا يدويًا
          }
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
                      CartCubit.get(context).cartList.clear();
                    },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white
                      ,):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                      navigateAndFinish(context: context,widget: HomeScreen1());
                     CartCubit.get(context).cartList.clear();
                    },color:AppColor.textColor2.withOpacity(0.5),colorIcon: Colors.white):Text("")
                ),
                childActionsLeftPortrait:CartCubit.get(context).cartList.isNotEmpty? GestureDetector(
                  onTap: () {
                    navigateTo(context: context,widget: EditeMyCart());
                  },
                  child: Text("EDIT Items".tr,style:
                  AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
                    decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
                  ),),
                ):SizedBox() ,
                childActionsLeftLandscape:CartCubit.get(context).cartList.isNotEmpty? GestureDetector(
                  onTap: () {
                    navigateTo(context: context,widget: EditeMyCart());
                  },
                  child: Text("EDIT Items".tr,style:
                  AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
                    decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
                  ),),
                ):SizedBox(),
                childActionsRightLandscape: GestureDetector(
                  onTap: () {
                    showDialog(
                      barrierColor: HexColor("#646982").withOpacity(0.7),
                      // <-- لون الخلفية الشفافة

                      context: context,
                      builder: (context) => Padding(
                        padding:  EdgeInsets.symmetric(horizontal: 32.0.w),
                        child: Continue(depositThreshold: widget.depositThreshold,depositPercentage: widget.depositPercentage,),
                      ),
                    );              },
                  child: Text("Continue".tr,style:
                  AppTextStyles.bodyTextStyle.copyWith(color: AppColor.primaryColor,
                    decoration: TextDecoration.underline,decorationColor: AppColor.primaryColor,
                  ),),
                ),
                visibleRight:orientation==Orientation.landscape? true:false,),
              body: CartCubit.get(context).cartList.isNotEmpty?
              Stack(
                children: [
                  buildOrdersList(ordersItem: CartCubit.get(context).cartList ,isEdite: false),
                  if(orientation==Orientation.portrait)
                  DraggableScrollableSheet(
                    initialChildSize: 0.2, // عند الفتح أول مرة
                    minChildSize: 0.1,
                    maxChildSize: 0.85, // عند السحب الكامل

                    builder: (context, scrollController) {

                      return Container(

                        decoration: BoxDecoration(
                            color: AppColor.backgroundColor,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r),topRight: Radius.circular(30.r))

                        ),
                        child: SingleChildScrollView(
                          controller: scrollController,
                          child: Padding(
                            padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.0.h),
                            child: Form(
                              key: formKey,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Center(
                                    child: Container(
                                      width: 50.w,
                                      height: 5.h,
                                      decoration: BoxDecoration(
                                        color: HexColor("#D8E3ED"),

                                        borderRadius: BorderRadius.circular(10.r),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 20.h),
                                  Text("Delivery type".tr, style: AppTextStyles.buttonTextStyle.copyWith
                                    (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                                  SizedBox(height: 16.h,),
                                  SizedBox(
                                    height: 45.h,

                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                                      itemBuilder: (context, index) =>GestureDetector(
                                          onTap: () {
                                            if (index == 0 && drawerCubit.address.isEmpty) {
                                              // عرض رسالة للمستخدم بأنه لازم يضيف عنوان
                                              showToast(text: "You must add a delivery location first.ً".tr, state: ToastStates.SUCCESS);
                                            }

                                            else{
                                              setState(() {
                                                _selectedIndexDelivery = index; // تحديد العنصر عند الضغط عليه
                                              });
                                            }

                                          },
                                          child: _deliveryTypeChip(typeLabel(typeKeys[index]), context,isSelected: _selectedIndexDelivery == index)) ,
                                      itemCount: typeKeys.length,
                                    ),
                                  ),
                                  SizedBox(height: 16.h,),
                                  Text("State".tr, style: AppTextStyles.buttonTextStyle.copyWith
                                    (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                                  SizedBox(height: 16.h,),
                                  SizedBox(
                                    height: 45.h,

                                    child: ListView.separated(
                                      scrollDirection: Axis.horizontal,
                                      separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                                      itemBuilder: (context, index) =>GestureDetector(
                                          onTap: () {
                                            if(index==0&&hasNotDirect==true){
                                              showToast(text:"You cannot directly order this order because one of the meals is only available through recommendations.If you want to place a direct order, please order the meal separately.".tr, state: ToastStates.SUCCESS);

                                            }
                                           else{
                                              setState(() {
                                                _selectedIndexState = index; // تحديد العنصر عند الضغط عليه
                                              });
                                            }
                                          },
                                          child: _deliveryTypeChip(typeLabelState(typeKeysState[index]), context,isSelected: _selectedIndexState == index)) ,
                                      itemCount: typeKeysState.length,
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
                                            hint: "Date".tr,
                                            enabled: false,
                                            onTap: () async {
                                              DateTime? pickedDate = await showDatePicker(
                                                builder: (context, child) {
                                                  return Theme(
                                                    data: Theme.of(context).copyWith(
                                                      colorScheme: ColorScheme.light(
                                                        primary: AppColor.primaryColor, // اللون الأساسي (لون العنوان و الدوائر المختارة)
                                                        onPrimary: Colors.white, // لون النص داخل الدائرة المختارة
                                                        onSurface: Colors.black, // لون النص العادي
                                                      ),
                                                      textButtonTheme: TextButtonThemeData(
                                                        style: TextButton.styleFrom(
                                                          foregroundColor: AppColor.primaryColor, // لون أزرار CANCEL و OK
                                                        ),
                                                      ),
                                                    ),
                                                    child: child!,
                                                  );
                                                },
                                                context: context,
                                                initialDate: DateTime.now(),
                                                firstDate: DateTime.now(), // لا يسمح بالتاريخ قبل اليوم
                                                lastDate: DateTime(2100),

                                              );

                                              if (pickedDate != null) {
                                                // تحويل التاريخ إلى نص بصيغة yyyy-MM-dd
                                                String formattedDate = "${pickedDate.year.toString().padLeft(4, '0')}"
                                                    "-${pickedDate.month.toString().padLeft(2, '0')}"
                                                    "-${pickedDate.day.toString().padLeft(2, '0')}";

                                                date.text = formattedDate;
                                              }
                                            },
                                            validate: (String? value) {
                                              if (value!.isEmpty) {
                                                return "date must not be empty".tr;
                                              }
                                              return null;
                                            },
                                          ),
                                        ),

                                        SizedBox(width: 8.w,),
                                        Expanded(
                                          child: GestureDetector(
                                            onTap: () async {
                                              final TimeOfDay? picked = await showTimePicker(
                                                context: context,
                                                initialTime: TimeOfDay.now(),

                                                builder: (BuildContext context, Widget? child) {
                                                  return Theme(
                                                    data: Theme.of(context).copyWith(
                                                      colorScheme: ColorScheme.light(
                                                        primary: AppColor.primaryColor,        // لون الأزرار ودوائر التحديد (برتقالي)
                                                        onPrimary: Colors.white,           // لون النص على الدائرة
                                                        onSurface: AppColor.textColor1,
                                                        secondary: AppColor.primaryColor,  // لون النص العام
                                                      ),
                                                      dialogBackgroundColor: AppColor.backgroundColor, // خلفية نافذة الساعة
                                                      timePickerTheme: TimePickerThemeData(
                                                        backgroundColor: Colors.white,
                                                        hourMinuteColor: Colors.grey.shade200,
                                                        hourMinuteTextColor: Colors.black87,
                                                        dialHandColor: Color(0xFFFF6A00),
                                                        dialBackgroundColor: Colors.grey.shade100,
                                                        entryModeIconColor: Color(0xFFFF6A00),

                                                      ),
                                                    ),
                                                    child: child!,
                                                  );
                                                },

                                              );

                                              if (picked != null) {
                                                setState(() {
                                                  selectedTime = picked;
                                                  hour.text = picked.format(context);
                                                });
                                              }
                                            }
                                            ,
                                            child: AbsorbPointer( // يمنع الكتابة اليدوية
                                              child: defaultTextFieldLog(
                                                controller: hour,
                                                type: TextInputType.none,
                                                hint: "Hour".tr,
                                                validate: (String? value) {
                                                  if (value == null || value.isEmpty) {
                                                    return "hour must not be empty".tr;
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 16.h,),
                                  Visibility(
                                    visible: (_selectedIndexDelivery==0&&DrawerCubit.get(context).address.isNotEmpty),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text("Delivery Address".tr, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.hintColor3,fontWeight: FontWeight.normal)),


                                      ],),
                                  ),
                                  Visibility(
                                      visible: (_selectedIndexDelivery==0&&DrawerCubit.get(context).address.isNotEmpty),
                                      child: SizedBox(height: 16.h,)),
                                  Visibility(
                                    visible: (_selectedIndexDelivery==0&&DrawerCubit.get(context).address.isNotEmpty),
                                    child: dropdownAddress(
                                items: DrawerCubit.get(context).address,
                                selectedValue: selectedAddress,
                                onChanged: (value) {
                                  setState(() {
                                    selectedAddress = value;
                                  });
                                },
                              ),
                            ),
                                  SizedBox(height: 16.h,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("TOTAL :".tr, style: AppTextStyles.buttonTextStyle.copyWith
                                        (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                                      SizedBox(width: 4.w,),
                                      Text(CartCubit.get(context).returnTotalPriceForAllMeals().toString(),style: AppTextStyles.headingLargeStyle.copyWith(
                                          color: AppColor.textColorSearch,fontWeight: FontWeight.normal),),

                                    ],),

                                  Visibility(
                                    visible:_selectedIndexDelivery==0 ,
                                    child:
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text("Delivery price :".tr, style: AppTextStyles.buttonTextStyle.copyWith
                                        (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                                      SizedBox(width: 4.w,),
                                      Text("15000",style: AppTextStyles.headingLargeStyle.copyWith(
                                          color: AppColor.textColorSearch,fontWeight: FontWeight.normal),),

                                    ],),
                                  ),
                                  SizedBox(height: 16.h,),
                                  Padding(
                                    padding: const EdgeInsets.symmetric( horizontal: 16),
                                    child: button(onPressed: () {
                                      if(formKey.currentState!.validate()){
                                        if (_selectedIndexState == -1) {
                                        showToast(text: "Please select the delivery method".tr, state: ToastStates.SUCCESS);
                                          return;
                                        }

                                        if (_selectedIndexDelivery == -1) {
                                          showToast(text: "Please select the delivery method".tr, state: ToastStates.SUCCESS);
                                          return;
                                        }



                                        if(_selectedIndexState==1&&
                               (widget.depositThreshold! >= CartCubit.get(context).returnTotalPriceForAllMeals())
                                            &&(_selectedIndexDelivery==0&&DrawerCubit.get(context).address.isNotEmpty)){//     تواصي مع دلفري
                              CartCubit.get(context).postOrderScheduled(
                                  type: "scheduled",
                                  date: date.text,
                                  time: hour.text,
                                  address: selectedAddress!.id.toString() ,
                                  deliveryMethod:typeKeys[_selectedIndexDelivery],
                                  );}

                                        if(_selectedIndexState==1&&
                                            (widget.depositThreshold! >= CartCubit.get(context).returnTotalPriceForAllMeals())
                                            &&_selectedIndexDelivery==1){//تواصي مندون دلفري
                                          CartCubit.get(context).postOrderScheduledWithoutDelivery(
                                            type: "scheduled",
                                            date: date.text,
                                            time: hour.text,
                                            deliveryMethod:typeKeys[_selectedIndexDelivery],
                                          );}




                                        //تواصي مع رعبون مندون دلفري
                                        if(_selectedIndexState==1&&
                                            (widget.depositThreshold! < CartCubit.get(context).returnTotalPriceForAllMeals())
                                            &&_selectedIndexDelivery==1){//حجز
                                          showDepositModal(context
                                              ,
                                              CartCubit.get(context).returnTotalPriceForAllMeals(),widget.depositThreshold!,
                                            () {
                                              CartCubit.get(context).postOrderScheduledWithoutDelivery(
                                                type: "scheduled",
                                                date: date.text,
                                                time: hour.text,
                                                deliveryMethod:typeKeys[_selectedIndexDelivery],
                                              );
                                              Navigator.of(context).pop();

                                            },widget.depositPercentage!,
                                          )   ;

                                       }

                                        //تواصي مع رعبون مع دلفري
                                        if(_selectedIndexState==1&&
                                            (widget.depositThreshold! < CartCubit.get(context).returnTotalPriceForAllMeals())
                                            &&(_selectedIndexDelivery==0&&DrawerCubit.get(context).address.isNotEmpty)){//حجز
                                          showDepositModal(context
                                            ,
                                            CartCubit.get(context).returnTotalPriceForAllMeals(),widget.depositThreshold!,
                                                () {
                                              CartCubit.get(context).postOrderScheduled(
                                                type: "scheduled",
                                                date: date.text,
                                                time: hour.text,
                                                address:selectedAddress!.id.toString(),

                                                deliveryMethod:typeKeys[_selectedIndexDelivery],
                                              );
                                              Navigator.of(context).pop();

                                            },widget.depositPercentage!,
                                          )   ;

                                        }



                                         if(_selectedIndexState==0&&(_selectedIndexDelivery==0&&DrawerCubit.get(context).address.isNotEmpty)){
                                          CartCubit.get(context).postOrderDirect(
                                            type: "direct",
                                            address: selectedAddress!.id.toString(),
                                            deliveryMethod:typeKeys[_selectedIndexDelivery],
                                          );
                                        }
                                        if(_selectedIndexState==0&&_selectedIndexDelivery==1){
                                          CartCubit.get(context).postOrderDirectWithoutDelivery(
                                            type: "direct",
                                            deliveryMethod:typeKeys[_selectedIndexDelivery],
                                          );
                                        }
                                      }
                                    }, text:
                                    ((widget.depositThreshold! < CartCubit.get(context).returnTotalPriceForAllMeals())&&
                                        _selectedIndexState==1)? "Continue".tr:"Order".tr),
                                  )

                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ):Center(child: Text( "No request has been added to the wallet.".tr,style:AppTextStyles.buttonTextStyle,)),




            ),
            if (state is OrderLoadingState)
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
  Widget _deliveryTypeChip(String label,context ,{bool isSelected = false}) {
    return Container(
      margin:  EdgeInsets.only(
        right: Directionality.of(context) == TextDirection.rtl ? 10.0 .w: 0.0.w, // Arabic (RTL)
        left: Directionality.of(context) == TextDirection.ltr ? 10.0.w : 0.0.w,
      ),
      padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(

        color: isSelected ? AppColor.primaryColor : AppColor.boxColors,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: HexColor("#D9D9D9")),
      ),
      child: Text(label, style: AppTextStyles.bodyTextStyle.copyWith(color:isSelected?AppColor.backgroundColor: AppColor.textColor1)),
    );}

}
