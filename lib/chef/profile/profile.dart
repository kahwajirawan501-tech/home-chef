import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/Model/ChefModel.dart';
import 'package:home_chef/chef/profile/state.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';

import 'package:image_picker/image_picker.dart';

import '../../shared/network/local/cache_helper.dart';
import '../../user_screen/component/categories_component.dart';
import '../Model/MealModel.dart';
import '../component/itemForChef.dart';
import 'cubit.dart';
import 'editProfile.dart';

class ProfileScreen extends StatefulWidget {
  final String chefId;

  const ProfileScreen({Key? key, required this.chefId}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _FooddetailsState();
}

class _FooddetailsState extends State<ProfileScreen> {
  int _selectedIndex = 0;
   String? _selectedCategory;
   List<MealModel>? _selectedItems;
  ChefModel? chefModel;
  @override
  void initState() {
    super.initState();
    final cubit = HomeChefProfileCubit.get(context);

    if ((widget.chefId ?? '').isNotEmpty) {
      cubit.getProfileChefById(id: widget.chefId);
      cubit.getCategoriesByChef(widget.chefId);
    } else {
      print("الـ chefId غير موجود!");
    }

  }

  @override
  Widget build(BuildContext context) {
    final cubit = HomeChefProfileCubit.get(context);
    final image = cubit.image;

    double screenWidth = MediaQuery.of(context).size.width;
    Orientation orientation = MediaQuery.of(context).orientation;
    print("Categories length: ${cubit.categories.length}");
    for (var cat in cubit.meals) {
      print(cat.name);
      print("Meals length: ${cubit.meals.length}");

    }


    return BlocConsumer<HomeChefProfileCubit, HomeChefProfileStates>(
        listener: (context, state) {
          print("📣 Bloc listener triggered with state: $state");

          if (state is HomeChefProfileCategorySuccessState) {
            print("✅ Categories loaded successfully");
            setState(() {
              if (cubit.categories.isNotEmpty) {
                _selectedCategory = cubit.categories[0].name;
                _selectedIndex = 0;
                _selectedItems = []; // مؤقت
                cubit.getMealsByCategory(cubit.categories[0].id);
              }
            });
          }

          if (state is HomeChefProfileMealSuccessState) {
            print("✅ Meals loaded successfully");
            setState(() {
              _selectedItems = cubit.meals;
            });
          }

          if (state is HomeChefProfileErrorState) {
            print("❌ Bloc Error State received with error: ${state.error}");

            if (state.error == 422 || state.error.toString().contains("422")) {
              print("⚠️ Validation error (422)");
              showToast(text: "Terooooor", state: ToastStates.EROOR);
            } else {
              showToast(text: "error", state: ToastStates.EROOR);
            }
          }
        }
,

        builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            childActionsLeftPortrait: defaultTextButton(
              function: () async {
                if (cubit.chefModel != null) {
                  final updated = await navigateTo(
                    context: context,
                    widget: Editprofile(chef: cubit.chefModel!),
                  );

                  if (updated == true) {
                    cubit.getProfileChefById(id: widget.chefId); // إعادة جلب البيانات
                  }
                } else {
                  showToast(text: "البيانات لم تُحمّل بعد", state: ToastStates.EROOR);
                }
              },

              color: AppColor.primaryColor,
              text: 'edit'.toUpperCase(),
            ),

            orientation: orientation,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('My Profile', style: AppTextStyles.searchTextStyle),
              ],
            ),
            context: context,
            leadingWidget: Builder(
              builder:
                  (context) =>
                      Directionality.of(context) == TextDirection.rtl
                          ? backIconsRight(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          )
                          : Directionality.of(context) == TextDirection.ltr
                          ? backIconsLeft(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          )
                          : Text(""),
            ),
            visibleRight: false,
          ),

          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 16.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (orientation == Orientation.portrait)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 150.w,
                              height: 150.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: HexColor('#ECF0F4'),
                                image: () {
                                  if (image != null) {
                                    return DecorationImage(
                                      image: FileImage(image),
                                      fit: BoxFit.cover,
                                    );
                                  } else if (cubit.chefModel?.profileImage != null &&
                                      cubit.chefModel!.profileImage!.isNotEmpty) {
                                    return DecorationImage(
                                      image: NetworkImage(
                                        'http://192.168.1.101:3000${cubit.chefModel!.profileImage}',
                                      ),
                                      fit: BoxFit.cover,
                                    );
                                  } else {
                                    return null;
                                  }
                                }(),
                              ),
                              child: (image == null &&
                                  (cubit.chefModel?.profileImage == null ||
                                      cubit.chefModel!.profileImage!.isEmpty))
                                  ? const Center(
                                child: Icon(
                                  Icons.person,
                                  size: 60,
                                  color: Colors.grey,
                                ),
                              )
                                  : null,
                            ),


                            SizedBox(width: 32.w),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cubit.chefModel?.fullName ?? 'chefName',
                                  style: AppTextStyles.categoriesTextStyle
                                      .copyWith(
                                        color: AppColor.textColorSearch,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),

                                SizedBox(height: 4.h),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star_border_outlined,
                                      size: 20.sp,
                                      color: AppColor.primaryColor,
                                    ),
                                    SizedBox(width: 4.w),
                                    Text(
                                      "6.9",
                                      style: AppTextStyles.bodyTextStyle
                                          .copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: AppColor.textColor1,
                                          ),
                                    ),

                                    // استخدام "range" من الـ Map
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),

                        SizedBox(height: 24.h),

                        Text(
                          "Bio",
                          style: AppTextStyles.categoriesTextStyle.copyWith(
                            color: AppColor.textColorSearch,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          cubit.chefModel?.description ?? '',
                          style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColor2)
                        ),

                        SizedBox(height: 24.h),
                        Text(
                          "Adders",
                          style: AppTextStyles.categoriesTextStyle.copyWith(
                            color: AppColor.textColorSearch,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12.h),

                        Text(
                          "",
                        //  cubit.chefModel?.address ?? '',
                          style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColor2)
                        ),
                        SizedBox(height: 24.h),
                        Text(
                          "Appartment",
                          style: AppTextStyles.categoriesTextStyle.copyWith(
                            color: AppColor.textColorSearch,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12.h),

                        Text(
                          "",
                        //  cubit.chefModel?.appartment ?? '',
                          style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColor2)
                        ),
                      ],
                    ),
                  //////////////////////////////////////////////////////
                  if (orientation == Orientation.landscape)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 200.h,
                            width: double.infinity,
                            child: ClipRRect(
                              borderRadius: BorderRadius.all(
                                Radius.circular(25.r),
                              ),
                              child: Image(
                                image: AssetImage("assets/images/cheff.png"),
                                // صورة بديلة),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Spicy chef",
                                style: AppTextStyles.categoriesTextStyle
                                    .copyWith(
                                      color: AppColor.textColorSearch,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "Maecenas sed diam eget risus varius blandit sit amet non magna."
                                " Integer posuere erat a ante venenatis dapibus posuere velit aliquet.",
                                style: AppTextStyles.buttonTextStyle.copyWith(
                                  color: AppColor.textColorCategories,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                              SizedBox(height: 16.h),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star_border_outlined,
                                    size: 20.spMin,
                                    color: AppColor.primaryColor,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    "6.9",
                                    style: AppTextStyles.bodyTextStyle.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.textColor1,
                                    ),
                                  ),

                                  // استخدام "range" من الـ Map
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 4.h),
                      ],
                    ),
                  SizedBox(height: 32.h),
                  SizedBox(
                    height: 40.h,

                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      separatorBuilder:
                          (context, index) => SizedBox(width: 8.w),
                      itemBuilder:
                          (context, index) => GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedIndex = index;
                                _selectedCategory = cubit.categories[index].name;
                                _selectedItems = []; // عشان تظهر رسالة انتظار
                              });

                              final categoryId = cubit.categories[index].id;
                              cubit.getMealsByCategory(categoryId);
                            },

                            child: category(
                              label: cubit.categories[index].name,
                              context: context,
                              isSelected: _selectedIndex == index,
                              border: Border.all(
                                width: 0.5.w,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                      itemCount: cubit.categories.length,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  _selectedItems == null || _selectedItems!.isEmpty
                      ? Text("")
                      : Text(
                    "${_selectedCategory} (${_selectedItems!.length})"
                    ,
                        style: AppTextStyles.categoriesTextStyle.copyWith(
                          color: AppColor.textColorSearch,
                        ),
                      ),

                  SizedBox(height: 16.h),
                  _selectedItems == null || _selectedItems!.isEmpty

                      ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.fastfood_outlined,
                              size: 64.sp,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              "No food items found",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                      // رسالة بديلة
                      : orientation == Orientation.portrait
                      ? GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: screenWidth > 600.w ? 2 : 1,
                          // إذا الشاشة واسعة يظهر 3 أعمدة
                          // mainAxisSpacing: 2.h,
                          crossAxisSpacing: 4.w,
                          childAspectRatio: screenWidth > 600.w ? 1 : 2,
                        ),
                        itemCount: _selectedItems!.length,
                        itemBuilder:
                            (context, index) => popularItemSearchFood(
                              food: _selectedItems![index],
                              context: context,
                              orientation: orientation,
                            ),
                      )
                      : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 1, // إذا الشاشة واسعة يظهر 3 أعمدة
                          // mainAxisSpacing: 8.h,
                          crossAxisSpacing: 4.w,
                        ),
                        itemCount: _selectedItems!.length,
                        itemBuilder:
                            (context, index) => popularItemSearchFood(
                              food: _selectedItems![index],
                              context: context,
                              orientation: orientation,
                            ),
                      ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
