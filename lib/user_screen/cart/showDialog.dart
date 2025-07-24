import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';

void showDepositModal(BuildContext context, int total, int deposit) {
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
                'طلبك يحتاج إلى رعبون',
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
                'نظرًا لأن هذا الطلب تواصي وسعره يتجاوز الحد المسموح بدون رعبون، يجب دفع دفعة مقدّمة قبل بدء التحضير.',
                textAlign: TextAlign.center,
                style: AppTextStyles.textFieldStyle,
              ),
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("إجمالي الطلب:", style: AppTextStyles.textFieldStyle),
                  Text("$total ل.س", style: AppTextStyles.textFieldStyle.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 6.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("قيمة الرعبون المطلوب:", style: AppTextStyles.textFieldStyle),
                  Text("$deposit ل.س", style: AppTextStyles.textFieldStyle.copyWith(color: AppColor.primaryColor, fontWeight: FontWeight.bold)),
                ],
              ),
              SizedBox(height: 10.h),
              Text(
                'سيتم إرسال طلبك إلى الطاهي للموافقة، وبعدها يُرجى رفع صورة إيصال الدفع.',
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
              text: 'إلغاء',
            ),
            buttonSheet(
              onPressed: () {
                Navigator.of(context).pop();
                // تابع تنفيذ الطلب هنا مثل sendOrder();
              },
              height: 40,
              width: 80,
              color: Colors.white,
              colorBackground: AppColor.primaryColor,
              text: 'تأكيد',
            ),
          ],
        ),
      );
    },
  );
}
