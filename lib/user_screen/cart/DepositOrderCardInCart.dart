import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/OrderDepositModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';
import 'package:image_picker/image_picker.dart';

class DepositOrderCard extends StatefulWidget {
  final OrderForDepositModel order;
  final bool isEdite;

  const DepositOrderCard({super.key, required this.order, required this.isEdite});

  @override
  State<DepositOrderCard> createState() => _DepositOrderCardState();
}

class _DepositOrderCardState extends State<DepositOrderCard> {
  File? image;
  String? imageFile;

  Future<void> _getFromGallery() async {
    final picker = ImagePicker();
    final pickFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickFile != null) {
      setState(() {
        imageFile = pickFile.path;
        image = File(pickFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    return BlocConsumer<CartCubit,CartStates>(
      listener: (context, state) {
        if(state is PostImageAsFileForDepositSuccessState){
        CartCubit.get(context).putImageForDeposit(CartCubit.get(context).image, CartCubit.get(context).idOrderDeposit);
        }
        else if(state is PostImageAsFileForDepositOrderErrorState){
          showToast(text: "error when image upload".tr, state: ToastStates.EROOR);

        }
        if(state is PutImageForDepositSuccessState){
          showToast(text:"Deposit has been updated successfully.", state: ToastStates.SUCCESS);
          Navigator.pop(context);


        }
        else if(state is PutImageForDepositOrderErrorState){
          showToast(text:"Deposit was not updated successfully.".tr, state: ToastStates.EROOR);

        }
      },
      builder:(context, state) =>Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
        elevation: 0,
        color: AppColor.backgroundColorBlack,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🧾 قائمة الوجبات
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: order.items?.length ?? 0,
              separatorBuilder: (_, __) => SizedBox(height: 8.h),
              itemBuilder: (context, index) {
                final item = order.items![index];
                final meal = item.meal;
                return Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: meal?.photos != null && meal!.photos!.isNotEmpty
                          ? Image.network(
                        "$api${meal.photos![0]}",
                        height: 120.h,
                        width: 110.w,
                        fit: BoxFit.cover,
                      )
                          : Image.asset(
                        "assets/images/Image.png",
                        height: 120.h,
                        width: 110.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            meal?.name ?? '',
                            style: AppTextStyles.searchTextStyle.copyWith(color: AppColor.backgroundColor),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '${meal?.price ?? 0} ل.س',
                            style: AppTextStyles.searchTextStyle.copyWith(
                              color: AppColor.backgroundColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'x${item.quantity}',
                            style: AppTextStyles.searchTextStyle.copyWith(
                              color: AppColor.backgroundColor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),

            SizedBox(height: 12.h),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {
                  showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, setModalState) {
                            return DraggableScrollableSheet(
                              initialChildSize: 0.4,
                              minChildSize: 0.2,
                              maxChildSize: 0.9,
                              expand: false,
                              builder: (context, scrollController) {
                                return Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.backgroundColor,
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(30.r),
                                      topRight: Radius.circular(30.r),
                                    ),
                                  ),
                                  child: SingleChildScrollView(
                                    controller: scrollController,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 16.0.h),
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

                                          Text(
                                            "You can transfer to one of the following accounts:",
                                            style: AppTextStyles.buttonTextStyle.copyWith(
                                              color: AppColor.hintColor3,
                                              fontWeight: FontWeight.normal,
                                            ),
                                          ),

                                          SizedBox(height: 10.h),

                                          ListView.builder(
                                            shrinkWrap: true,
                                            physics: NeverScrollableScrollPhysics(), // لتجنب التمرير داخل التمرير
                                            itemCount: order.items![0].meal!.chefId!.depositReceivers!.length,
                                            itemBuilder: (context, index) {
                                              final receiver = order.items![0].meal!.chefId!.depositReceivers![index];
                                              return ListTile(
                                                leading: Icon(Icons.account_balance_wallet_outlined, color: AppColor.primaryColor),
                                                title: Text(
                                                  receiver.fullName!,
                                                  style: AppTextStyles.buttonTextStyle.copyWith(
                                                    color: AppColor.hintColor3,
                                                    fontWeight: FontWeight.normal,
                                                  ),
                                                ),
                                                subtitle: Column(
                                                  children: [
                                                    Text(
                                                      receiver.method!,
                                                      style: AppTextStyles.buttonTextStyle.copyWith(
                                                        color: AppColor.hintColor3.withOpacity(0.7),
                                                        fontSize: 12.sp,
                                                      ),
                                                    ),
                                                    SizedBox(height: 4.h,),
                                                    Text(
                                                      receiver.contactNumber!,
                                                      style: AppTextStyles.buttonTextStyle.copyWith(
                                                        color: AppColor.hintColor3.withOpacity(0.7),
                                                        fontSize: 12.sp,
                                                      ),
                                                    ),
                                                  ],
                                                ),


                                              );
                                            },
                                          ),

                                          SizedBox(height: 16.h),

                                          Text("Please upload the receipt:", style: AppTextStyles.buttonTextStyle.copyWith
                                            (color: AppColor.hintColor3,fontWeight: FontWeight.normal)),
                                          SizedBox(height: 16.h),
                                          GestureDetector(
                                            onTap: () async {
                                              final picker = ImagePicker();
                                              final pickFile = await picker.pickImage(source: ImageSource.gallery);
                                              if (pickFile != null) {
                                                setState(() {
                                                  imageFile = pickFile.path;
                                                  image = File(pickFile.path);
                                                });
                                                setModalState(() {}); // لإعادة بناء الجزء داخل المودال
                                              }
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 150,
                                              decoration: BoxDecoration(
                                                color: AppColor.boxColors,
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(color: Colors.grey),
                                              ),
                                              child: imageFile == null
                                                  ? Center(child: Icon(Icons.upload_file, size: 40, color: Colors.grey))
                                                  : Image.file(File(imageFile!), fit: BoxFit.cover),
                                            ),
                                          ),
                                          SizedBox(height: 16.h,),
                                          Padding(
                                              padding: const EdgeInsets.symmetric( horizontal: 16),
                                              child: button(onPressed: () {
                                          CartCubit.get(context).postImageAsFileForDeposit(image!,order.sId!);
                                              }, text:
                                              "Upload")),

                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      }

                  );
                },
                icon: Icon(Icons.upload_file, color: AppColor.primaryColor, size: 20.sp),
                label: Text(
                  'الاستمرار لرفع إيصال الدفع',
                  style: TextStyle(
                    color: AppColor.primaryColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
