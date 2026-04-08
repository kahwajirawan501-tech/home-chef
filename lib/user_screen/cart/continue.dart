import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/addressModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/showDialog.dart';
import 'package:home_chef/user_screen/cart/utils.dart';
import 'package:home_chef/user_screen/component/Dropdown_Address.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';

import 'cubit/cubit.dart' show CartCubit;

class Continue extends StatefulWidget {
  final int? depositThreshold;
  final int ?depositPercentage;

  const Continue({super.key, this.depositThreshold, this.depositPercentage});

  @override
  State<Continue> createState() => _ContinueState();
}

class _ContinueState extends State<Continue> {
  var address=TextEditingController();
  var date=TextEditingController();
  var hour=TextEditingController();
  AddressModel? selectedAddress;


  TimeOfDay? selectedTime;
  int _selectedIndexDelivery=-1;
  int _selectedIndexState=-1;
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final drawerCubit = DrawerCubit.get(context);
    bool hasNotDirect = CartCubit.get(context)
        .cartList
        .any((meal) => meal.notdirect == true);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.r),
      ),
      backgroundColor: AppColor.backgroundColor,
      child: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 12.0.w,vertical: 16.0.h),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  children: [
                    Text("Delivery Address".tr, style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                    Spacer(),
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
                            showToast(text: "You cannot directly order this order because one of the meals is only available through recommendations.If you want to place a direct order, please order the meal separately.ً".tr, state: ToastStates.SUCCESS);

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
                    Navigator.pop(context);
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
  }
  Widget _deliveryTypeChip(String label,context ,{bool isSelected = false}) {
    return Container(
      margin:  EdgeInsets.only(
        right: Directionality.of(context) == TextDirection.rtl ? 10.0 .w: 0.0.w, // Arabic (RTL)
        left: Directionality.of(context) == TextDirection.ltr ? 10.0.w : 0.0.w,
      ),
      padding:  EdgeInsets.symmetric(horizontal: 16.w,),
      decoration: BoxDecoration(

        color: isSelected ? AppColor.primaryColor : AppColor.boxColors,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: HexColor("#D9D9D9")),
      ),
      child: Center(
        child: Text(label, style: AppTextStyles.bodyTextStyle.
        copyWith(color:isSelected?AppColor.backgroundColor: AppColor.textColor1)),
      ),
    );}

}
