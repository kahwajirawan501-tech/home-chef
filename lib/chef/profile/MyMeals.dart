import 'dart:io';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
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

class MyMealsScreen extends StatefulWidget {
  final String chefId;

  const MyMealsScreen({Key? key, required this.chefId}) : super(key: key);

  @override
  State<MyMealsScreen> createState() => _FooddetailsState();
}

class _FooddetailsState extends State<MyMealsScreen> {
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

    return BlocConsumer<HomeChefProfileCubit, HomeChefProfileStates>(
      listener: (context, state) {
        if (state is HomeChefDeleteMealSuccessState) {
          showToast(text: 'Meal deleted successfully', state: ToastStates.SUCCESS);

          setState(() {
            _selectedItems?.removeWhere((m) => m.id == state.mealId);
          });

          // لو تفضّل إعادة الجلب بدل الحذف المحلي:
          // context.read<HomeChefProfileCubit>().getMealsByCategory(cubit.categories[_selectedIndex].id);
        }

        if (state is HomeChefDeleteMealErrorState) {
          showToast(text: 'فشل الحذف: ${state.error}', state: ToastStates.EROOR);
        }

        if (state is HomeChefProfileCategorySuccessState) {
          setState(() {
            if (cubit.categories.isNotEmpty) {
              _selectedCategory = cubit.categories[0].name;
              _selectedIndex = 0;
              _selectedItems = [];
              cubit.getMealsByCategory(cubit.categories[0].id);
            }
          });
        }

        if (state is HomeChefProfileMealSuccessState) {
          setState(() {
            _selectedItems = cubit.meals;
          });
        }


        if (state is HomeChefProfileErrorState) {
          if (state.error == 422 || state.error.toString().contains("422")) {
            showToast(text: "Terooooor", state: ToastStates.EROOR);
          } else {
            showToast(text: "error", state: ToastStates.EROOR);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColor.backgroundColor,

          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 60.h),
            child: SingleChildScrollView(
              child: Column(

                children: [

                  SizedBox(
                    height: 50.h,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center, // يخليهم بالنص
                        children: List.generate(cubit.categories.length, (index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedIndex = index;
                                  _selectedCategory = cubit.categories[index].name;
                                  _selectedItems = [];
                                });
                                final categoryId = cubit.categories[index].id;
                                cubit.getMealsByCategory(categoryId);
                              },
                              child: category(
                                label: cubit.categories[index].name,
                                context: context,
                                isSelected: _selectedIndex == index,
                                border: Border.all(width: 0.5.w, color: Colors.grey),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ),

                  SizedBox(height: 12.h),
                 // if (_selectedItems != null && _selectedItems!.isNotEmpty)
                    ConditionalBuilder(

                        condition: state is !HomeChefProfileMealLoadingState,
                        builder:(context) => (_selectedItems != null && _selectedItems!.isNotEmpty)? Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [

                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: _selectedCategory ?? '',
                                    style: AppTextStyles.categoriesTextStyle.copyWith(
                                      color: AppColor.textColorSearch,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '  ${_selectedItems!.length}',
                                    style: AppTextStyles.bodyTextStyle.copyWith(
                                      color: AppColor.primaryColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ):SizedBox() ,
                        fallback:(context) =>  SizedBox(), ),

                  SizedBox(height: 8.h),
                   ConditionalBuilder(
                       condition: state is !HomeChefProfileMealLoadingState,
                       builder: (context) => (_selectedItems == null || _selectedItems!.isEmpty)
                           ?Padding(
                             padding:  EdgeInsets.symmetric(horizontal:16.0.w,vertical: 50.h),
                             child: Center(
                                                      child: Column(
                             mainAxisSize: MainAxisSize.min,
                             children: [
                               Icon(Icons.fastfood_outlined, size: 64.sp, color: Colors.grey),
                               SizedBox(height: 10.h),
                               Text("No food items found", style: TextStyle(color: Colors.grey)),
                             ],
                                                      ),
                                                    ),
                           ):
                       GridView.builder(
                         shrinkWrap: true,
                         physics: NeverScrollableScrollPhysics(),
                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                           crossAxisCount: orientation == Orientation.portrait
                               ? (screenWidth > 600.w ? 2 : 1)
                               : 1,
                           crossAxisSpacing: 4.w,
                           childAspectRatio: orientation == Orientation.portrait
                               ? (screenWidth > 600.w ? 1 : 2)
                               : 3,
                         ),
                         itemCount: _selectedItems!.length,
                         itemBuilder: (context, index) => popularItemSearchFood(
                           food: _selectedItems![index],
                           context: context,
                           orientation: orientation,
                         ),
                       ) ,
                       fallback: (context) => Padding(
                         padding:  EdgeInsets.symmetric(horizontal:16.w,vertical: 50.h),
                         child: Center(child: CircularProgressIndicator(color: AppColor.primaryColor,)),
                       ),
                   )
                  ,

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
