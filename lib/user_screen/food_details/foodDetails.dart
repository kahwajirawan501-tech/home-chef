import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/food_details/image_slider.dart';

class FoodDetails extends StatefulWidget {
  const FoodDetails({super.key});

  @override
  State<FoodDetails> createState() => _FooddetailsState();
}

class _FooddetailsState extends State<FoodDetails> {
  var not=TextEditingController();
  var date=TextEditingController();
  var hour=TextEditingController();

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar:
      appbar(
          orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Details',style: AppTextStyles.searchTextStyle,),

            ],
          ), context: context,
          leadingWidget: Builder(

              builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                Navigator.pop(context);
              },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                Navigator.pop(context);

              },):Text("")
          ),
          visibleRight: false),

      bottomNavigationBar:
      orientation == Orientation.portrait? Container(
        decoration: BoxDecoration(
            color: AppColor.boxColors,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r),topRight: Radius.circular(30.r))

        ),
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.0.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("\$39", style: AppTextStyles.priceTextStyle),
                  Counter(),

                ],),
              SizedBox(height: 16.h,),
              Padding(
                padding:  EdgeInsets.symmetric( horizontal: 16.w),
                child: button(onPressed: () {

                }, text: "Add to cart"),
              )

            ],
          ),
        ),
      ):SizedBox(),

      body: orientation == Orientation.portrait?
      Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ImageSlider(),
              SizedBox(height: 16.h,),
              Container(

                  padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(strokeAlign: 1.0,color: Colors.grey)
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,

                    children: [
                      Text('Pansi Coffe House',style:
                      AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,
                          fontWeight: FontWeight.normal),),
                      Spacer(),
                      Row(
                        children: [
                          Icon(Icons.star_border_outlined, size: 20.sp, color: AppColor.primaryColor),
                          SizedBox(width: 4.w,),
                          Text("6.9", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map

                        ],
                      ),
                    ],
                  )),
              SizedBox(height: 16.h,),
              Text("pizza calzone european",
                style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
              SizedBox(height: 4.h,),
              Text("Prosciutto e funghi is a pizza variety that is topped with tomato sauce."
                  "Prosciutto e funghi is a pizza variety that is topped with tomato sauce.",
                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
              SizedBox(height: 16.h,),
          Text("Date",
            style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),

          SizedBox(height: 8.h,),
          defaultTextFieldLog(
            controller: date,
            type: TextInputType.datetime,
            hint: "date",
            validate: (String? value) {
              if (value!.isEmpty) {
                return "name must not be empty";
              }

              return null;
            },),
              SizedBox(height: 8.h,),
              Text("Hour",
                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),

              SizedBox(height: 8.h,),
              defaultTextFieldLog(
                controller: hour,
                type: TextInputType.text,
                hint: "hour",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "hour must not be empty";
                  }

                  return null;
                },
              ),
              SizedBox(height: 8.h,),

              Text("Any special request ?",
                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),

              SizedBox(height: 8.h,),
              defaultTextFieldLog(
                controller: not,
                type: TextInputType.text,
                hint: "any thing ..",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "not must not be empty";
                  }

                  return null;
                },
              ),

            ],
          ),
        ),
      ): Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.0.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ImageSlider(),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text('Pansi Coffe House',style:
                            AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,
                                fontWeight: FontWeight.normal),),
                            Spacer(),
                            Row(
                              children: [
                                Icon(Icons.star_border_outlined, size: 20.r, color: AppColor.primaryColor),
                                SizedBox(width: 4.w,),
                                Text("6.9", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map

                              ],
                            ),
                          ],
                        ),
                        Text("pizza calzone european",
                          style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(width: 4.w,),
                        Text("Prosciutto e funghi is a pizza variety that is topped with tomato sauce."
                            "Prosciutto e funghi is a pizza variety that is topped with tomato sauce.",
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),


                      ],
                    ),
                  ),

                ],
              ),
              SizedBox(height: 16.h,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text("Date",
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(height: 8.h,),
                        defaultTextFieldLog(
                          controller: date,
                          type: TextInputType.datetime,
                          hint: "date",
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "name must not be empty";
                            }
                            return null;
                          },),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text("Hour",
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(height: 8.h,),
                        defaultTextFieldLog(
                          controller: hour,
                          type: TextInputType.text,
                          hint: "hour",
                          validate: (String? value) {
                            if (value!.isEmpty) {
                              return "hour must not be empty";
                            }

                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h,),

              Text("Any special request ?",
                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
              SizedBox(height: 16.h,),
              defaultTextFieldLog(
                controller: not,
                type: TextInputType.text,
                hint: "any thing ..",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "name must not be empty";
                  }

                  return null;
                },

              ),
              SizedBox(height: 16.h,),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text("\$39", style: AppTextStyles.categoriesTextStyle),
                      Spacer(),
                      Counter(width: 70.w,height: 50.h),

                    ],),
                  SizedBox(height: 16.h,),
                  SizedBox(
                    width: 300.w,
                    child: button(onPressed: () {

                    }, text: "Add to cart"),
                  ),
                  SizedBox(height: 16.h,),


                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
