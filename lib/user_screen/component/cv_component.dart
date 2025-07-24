import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
Future<File?> pickPdfFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['pdf'],
  );

  if (result != null && result.files.single.path != null) {
    return File(result.files.single.path!);
  } else {
    // المستخدم لم يختر ملف
    return null;
  }
}
Widget cvComponent({

 required String fileName,
  final GestureTapCallback? onTap
})=>   GestureDetector(
  onTap:onTap,

  child: Container(
    decoration: BoxDecoration(
      color: AppColor.boxColors,
      borderRadius: BorderRadius.circular(12.r),
    ),
    child: Padding(
      padding:  EdgeInsets.symmetric(vertical: 16.h,horizontal: 16.w),
      child:  Row(
        children: [
          Icon(
            Icons.picture_as_pdf,
            size: 25.spMin,
          ),
          Expanded(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(fileName,maxLines: 1,overflow: TextOverflow.ellipsis,
              ),

            ),
          ),
        ],
      ),

    ),
  ),
);