import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/Model/history_order.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';

import '../../shared/styles/colors.dart';

class MealRatingScreen extends StatefulWidget {
  final List<Items> items;
MealRatingScreen({required this.items});

@override
  _MealRatingScreenState createState() => _MealRatingScreenState();
}

class _MealRatingScreenState extends State<MealRatingScreen> {

  List<Map<String, dynamic>> ratings = [];
  @override
  void initState() {
    super.initState();

    // تجهيز قائمة التقييمات بناءً على العناصر القادمة
    ratings = widget.items.map((item) {
      return {
        'mealId': item.meal?.sId ?? '',
        'rating': 0.0,
        'comment': '',
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DrawerCubit,DrawerStates>(
      listener: (context, state) {
        if(state is postRatingSucssessfullStateStates){
         Navigator.pop(context)  ;
        }
        if(state is postRatingErrorStateStates){
          showToast(text: state.message, state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
            backgroundColor: AppColor.backgroundColor,

            appBar: appbar(
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Rating order".tr,style: AppTextStyles.searchTextStyle,),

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
            body: ListView.builder(
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final item = widget.items[index];
                final meal = item.meal;

                return Card(
                  color: AppColor.boxColors,
                  margin: EdgeInsets.symmetric(vertical: 12.h,horizontal: 16.w),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),

                  ),
                  elevation: 1,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: meal?.photos != null && meal!.photos!.isNotEmpty
                                  ? Image.network(
                                api+meal.photos![0],
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    "assets/images/Image.png",
                                    fit: BoxFit.cover,
                                    width: 60, // ضع الحجم المناسب للصورة
                                    height: 60,
                                  );
                                },
                              )
                                  : Image.asset(
                                imageCopy,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    meal?.name ?? '',
                                    style: AppTextStyles.textFieldStyle.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.textColorSearch,
                                      fontSize: 14.spMin,
                                    ),
                                  ),
                                  Text(
                                    meal?.ingredients ?? '',
                                    style: AppTextStyles.textFieldStyle.copyWith(
                                      fontWeight: FontWeight.normal,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        SizedBox(height: 12.h),
                        Text("The Rating:".tr, style: AppTextStyles.textFieldStyle.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColor.textColorSearch)),
                        RatingBar.builder(
                          initialRating: ratings[index]['rating'],
                          minRating: 1,
                          direction: Axis.horizontal,
                          allowHalfRating: true,
                          itemSize: 24,
                          itemCount: 5,
                          itemPadding: EdgeInsets.symmetric(horizontal: 4.0.w),
                          itemBuilder: (context, _) => Icon(Icons.star, color: AppColor.primaryColor),
                          onRatingUpdate: (rating) {
                            setState(() {
                              ratings[index]['rating'] = rating;
                            });
                          },
                        ),
                        SizedBox(height: 12.h),
                        TextField(
                          maxLines: 3,

                          decoration: InputDecoration(
                            labelText: "Write your comment...".tr,
                            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                            labelStyle: AppTextStyles.appBarTextStyle.copyWith(color: AppColor.textColorSearch),
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: AppColor.textColorSearch.withOpacity(0.4))),
                            focusedBorder: OutlineInputBorder(

                                borderSide: BorderSide(color: AppColor.textColorSearch.withOpacity(0.4))),
                          ),

                          onChanged: (text) {
                            ratings[index]['comment'] = text;
                          },
                          cursorColor: AppColor.primaryColor,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            bottomNavigationBar: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 16.0.h,vertical: 16.0.w),
              child: button(
                  onPressed: () {
                    // حضّر البودي كما يطلب الـ API
                    final reviews = ratings
                        .where((r) => (r['mealId'] as String).isNotEmpty && (r['rating'] as double) > 0)
                        .map((r) {
                      final map = {
                        'mealId': r['mealId'],
                        // إذا الـ API يريد Integer:
                        'rating': (r['rating'] as double).round(),
                      };

                      final comment = (r['comment'] ?? '').toString().trim();
                      if (comment.isNotEmpty) map['comment'] = comment; // التعليق اختياري

                      return map;
                    }).toList();

                    if (reviews.isEmpty) {
                      showToast(text: "Add at least one rating".tr, state: ToastStates.WARNING);
                      return;
                    }

                    DrawerCubit.get(context).postRating(ratings: reviews);
                  }
                  ,

                  text: "Send Rating".tr
              ),
            ),
          ),
          if (state is postRatingLoadStateStates)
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
}
