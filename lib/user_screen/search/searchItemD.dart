import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/chef_colum_component.dart';
import 'package:home_chef/user_screen/component/popular_item_search_food_component.dart';
import 'package:home_chef/user_screen/filter/filter_screen.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/food_details/foodDetailsReady.dart';
import 'package:home_chef/user_screen/home/chefModel.dart';
import 'package:home_chef/user_screen/my_orders/orderModel.dart';
import 'package:home_chef/user_screen/search/chef_suggested_Model.dart';
import 'package:home_chef/user_screen/search/popularSearchModel.dart';
import 'package:home_chef/user_screen/search/recent_keywordsModel.dart';

class SearchScreenItemD extends StatefulWidget {
  const SearchScreenItemD({super.key});

  @override
  State<SearchScreenItemD> createState() => _SearchScreenItemDState();
}

class _SearchScreenItemDState extends State<SearchScreenItemD> {

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;


    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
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
                            Text('food',style: AppTextStyles.appBarTextStyle.copyWith(color: AppColor.textColorSearch),),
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
                childActionsRightPortrait: filter(onTap: () {

                  showDialog(
                    barrierColor: HexColor("#646982").withOpacity(0.7),
                    // <-- لون الخلفية الشفافة

                    context: context,
                    builder: (context) => const FilterScreen(),
                  );            },),//filter
                childActionsRightLandscape:filter(onTap: () {

                  showDialog(
                    barrierColor: HexColor("#646982").withOpacity(0.7),
                    // <-- لون الخلفية الشفافة

                    context: context,
                    builder: (context) => const FilterScreen(),
                  );            },height: 50.h,width: 50.h) ,//filter
                childActionsLeftPortrait:search() ,//search
                childActionsLeftLandscape:search(height: 50.h,width: 50.h), //search
                visibleRight: true),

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
                    Text("Popular Burgers", style: AppTextStyles.categoriesTextStyle),

                  ],
                ),
                SizedBox(height: 16.h,),
                if (orientation == Orientation.portrait)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: popularSearch.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: screenWidth > 600.w ? 4 : 2, // إذا الشاشة واسعة يظهر 3 أعمدة
                      mainAxisSpacing: 16.w,
                      crossAxisSpacing: 16.h,
                      childAspectRatio: screenWidth > 600.w ? 0.9 : 0.9,
                    ),
                    itemBuilder: (context, index) => popularItemSearchFood(food: popularSearch[index],context: context,orientation: orientation)
                    ,
                  ),
                if (orientation == Orientation.landscape)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: popularSearch.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:  3, // إذا الشاشة واسعة يظهر 3 أعمدة
                      mainAxisSpacing: 8.h,
                      crossAxisSpacing: 32.w,

                    ),
                    itemBuilder: (context, index) => popularItemSearchFood(food: popularSearch[index],context: context,orientation: orientation)
                    ,
                  ),

                SizedBox(height: 16.h,),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("chef", style: AppTextStyles.categoriesTextStyle),
                    //See All >
                    //Text("See All >", style: AppTextStyles.bodyTextStyle.copyWith(color: HexColor("#333333"))),


                  ],
                ),
                if (orientation == Orientation.portrait)

                  Column(
                    children: [

                      ListView.separated(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                          itemBuilder: (context, index) => SizedBox(height: 16.h,),
                          separatorBuilder: (context, index) => chefCardColum(chef: chefsSuggested[index],context: context,onTap:  () {
                            navigateTo(context: context,widget: ChefDetails());
                          }),
                          itemCount: chefs.length+1),
                    ],
                  ),
                if (orientation == Orientation.landscape)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(

                      crossAxisCount:  2, // إذا الشاشة واسعة يظهر 3 أعمدة
                      mainAxisSpacing: 16.h,
                      crossAxisSpacing: 16.w,
                      childAspectRatio:1.1,//1.4

                    ),
                    itemCount: chefs.length,
                    itemBuilder: (context, index) =>chefCardColum(chef: chefsSuggested[index],context: context,onTap:
                        () {
                      navigateTo(context: context,widget: ChefDetails());
                    }),

                  ),

              ],
            ),
          ),
        )

    );
  }
}



