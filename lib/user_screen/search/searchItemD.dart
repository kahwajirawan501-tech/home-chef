import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/chef_colum_component.dart';
import 'package:home_chef/user_screen/component/chef_row_component.dart';
import 'package:home_chef/user_screen/filter/filter_screen.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/search/cubit/cubit.dart';
import 'package:home_chef/user_screen/search/cubit/states.dart';
import 'package:home_chef/user_screen/search/recent_keywordsModel.dart';

import '../component/item_food_search_component.dart' show popularItemSearchFood;

class SearchScreenItemD extends StatefulWidget {
  final String searchKeyword;
  final double?depositThreshold;
  const SearchScreenItemD({super.key, required this.searchKeyword, this.depositThreshold});

  @override
  State<SearchScreenItemD> createState() => _SearchScreenItemDState();
}

class _SearchScreenItemDState extends State<SearchScreenItemD> {

  @override
  Widget build(BuildContext context) {


    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SearchCubit,SearchStates>(
      
      listener: (context, state) {
        
      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
              backgroundColor: AppColor.backgroundColor,
              appBar:
              appbar(orientation: orientation,
                  title:  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(

                          padding:  EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                          decoration: BoxDecoration(
                              color: HexColor("#ECF0F4"),
                              borderRadius: BorderRadius.circular(20.r)),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(widget.searchKeyword, style: AppTextStyles.appBarTextStyle.copyWith(color: AppColor.textColorSearch)),
                              Icon(Icons.arrow_drop_down,color: AppColor.primaryColor,)
                            ],
                          )),
                    ],
                  ),
                  context: context,
                  leadingWidget: Builder(

                      builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                        Navigator.pop(context);
                      },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                        Navigator.pop(context);
                      },):Text("")
                  ),
                  // childActionsRightPortrait: filter(onTap: () {
                  //
                  //   showDialog(
                  //     barrierColor: HexColor("#646982").withOpacity(0.7),
                  //     // <-- لون الخلفية الشفافة
                  //
                  //     context: context,
                  //     builder: (context) => const FilterScreen(),
                  //   );            },),//filter
                  // childActionsRightLandscape:filter(onTap: () {
                  //
                  //   showDialog(
                  //     barrierColor: HexColor("#646982").withOpacity(0.7),
                  //     // <-- لون الخلفية الشفافة
                  //
                  //     context: context,
                  //     builder: (context) => const FilterScreen(),
                  //   );            },height: 50.h,width: 50.h) ,//filter
                  // childActionsLeftPortrait:search() ,//search
                  // childActionsLeftLandscape:search(height: 50.h,width: 50.h), //search
                  visibleRight: false),

              body: Padding(
                padding:  EdgeInsets.symmetric(horizontal: 18.0.w),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Popular Meals".tr, style: AppTextStyles.categoriesTextStyle),

                        ],
                      ),
                      SizedBox(height: 16.h,),
                         ListView.separated(
                             shrinkWrap: true,
                             physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                             itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                             separatorBuilder: (context, index) =>popularItemSearchFood
                               (food:SearchCubit.get(context).searchMeals[index],context: context
                                 ,orientation: orientation, chefName: null,
                                 fromScreen:"SearchScreenItemD" ,depositThreshold: widget.depositThreshold),
                             itemCount: SearchCubit.get(context).searchMeals.length+1),


                      SizedBox(height: 16.h,),

                      // Row(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text("chef", style: AppTextStyles.categoriesTextStyle),
                      //     //See All >
                      //     //Text("See All >", style: AppTextStyles.bodyTextStyle.copyWith(color: HexColor("#333333"))),
                      //
                      //
                      //   ],
                      // ),
                      // SizedBox(height: 8.h,),
                      // Column(
                      //   children: [
                      //     ListView.separated(
                      //         shrinkWrap: true,
                      //         physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                      //         itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                      //         separatorBuilder: (context, index) => chefCardRow(chef: chefs[index],context: context,onTap:  () {
                      //           navigateTo(widget: ChefDetails(),context: context);
                      //         }),
                      //         itemCount: chefs.length+1),
                      //   ],
                      // ),
                    ],
                  ),
                ),
              )

          ),
          if (state is SearchChefOrDishesLoadingState)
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



