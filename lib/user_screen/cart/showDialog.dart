import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

void showDepositModal(BuildContext context, int total, int deposit,   VoidCallback? onPressed,
 int depositPercentage

) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: AppColor.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Column(
            children: [
              Icon(Icons.lock, size: 40.spMin, color: AppColor.primaryColor),
              SizedBox(height: 10.h),
              Text(
                "Your request requires a deposit.".tr,
                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColor1),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10.h),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Since this order is a recommendation and its price exceeds the allowed limit without a deposit, an advance payment must be made before preparations begin.".tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.textFieldStyle,
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total demand:".tr, style: AppTextStyles.textFieldStyle),
                  Text("$total${"S.P".tr}", style: AppTextStyles.textFieldStyle.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("The value of the required down payment:".tr, style: AppTextStyles.textFieldStyle),
                  Text("$depositPercentage % ${"from the request".tr}", style: AppTextStyles.textFieldStyle.copyWith(color: AppColor.primaryColor, fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                "${"The amount you should be terrified of is :".tr} ${(depositPercentage/100)*total}",
                textAlign: TextAlign.center,
                style: AppTextStyles.textFieldStyle,
              ),
              Text(
                "Your request will be sent to the chef for approval, and then please upload a picture of the payment receipt.".tr,
                textAlign: TextAlign.center,
                style: AppTextStyles.textFieldStyle,
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            buttonSheet(
              onPressed: () {
                Navigator.of(context).pop();
              },
              height: 40,
              width: 80,
              color: AppColor.textColor1,
              colorBackground: AppColor.boxColors,
              text: 'Cancellation'.tr,
            ),
            buttonSheet(
              onPressed:onPressed,
              height: 40,
              width: 80,
              color: Colors.white,
              colorBackground: AppColor.primaryColor,
              text: 'Confirmation'.tr,
            ),
          ],
        ),
      );
    },
  );
}
