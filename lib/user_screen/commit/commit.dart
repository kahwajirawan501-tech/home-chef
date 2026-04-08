
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart%20';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

class CommitMeal extends StatefulWidget  {
  final List<String> comments;
  const CommitMeal({super.key, required this.comments});

  @override
  State<CommitMeal> createState() => _CommitMealState();
}

class _CommitMealState extends State<CommitMeal> {
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,

      appBar: appbar(
          orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Review".tr,style: AppTextStyles.searchTextStyle,),

            ],
          ), context: context,
          leadingWidget: Builder(

              builder: (context) =>Directionality.of(context) == TextDirection.rtl?
              backIconsRight(onPressed: () {
                Navigator.pop(context);
              },)
                  :Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                Navigator.pop(context);



              },):Text("")
          ),
          visibleRight: false),
      body: widget.comments.isEmpty
          ? Text("")
          : ListView.separated(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        itemCount: widget.comments.length,
        separatorBuilder: (_, __) => SizedBox(height: 8.h),
        itemBuilder: (context, index) {
          final text = widget.comments[index];
          return _CommentCard( text: text);
        },
      ),








    );
  }

}class _CommentCard extends StatelessWidget {
  final String text;

  const _CommentCard({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight, // الرسالة على الطرف اليمين
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        constraints: BoxConstraints(maxWidth: 280.w),
        decoration: BoxDecoration(
          color: AppColor.boxColorProfile,// لون الفقاعة
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12.r),
            topRight: Radius.circular(12.r),
            bottomLeft: Radius.circular(12.r),
            bottomRight: Radius.circular(0), // مبوزة من تحت يمين
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.textFieldStyle.copyWith(
            color: AppColor.textColorSearch,
            fontSize: 14.spMin,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}


