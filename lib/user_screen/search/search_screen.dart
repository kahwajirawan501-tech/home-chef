import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:home_chef/user_screen/component/chef_colum_component.dart';
import 'package:home_chef/user_screen/component/chef_row_component.dart';
import 'package:home_chef/user_screen/search/chef_suggested_Model.dart';
import 'package:home_chef/user_screen/search/recent_keywordsModel.dart';
import 'package:home_chef/user_screen/search/searchItemD.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {

  int _selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
   final Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
        backgroundColor: AppColor.backgroundColor,
        appBar:
            appbar(orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Search',style: AppTextStyles.searchTextStyle,),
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
                childActionsLeftPortrait:cart() ,
                childActionsLeftLandscape:cart(onPressed: () {
                  navigateTo(context: context,widget: MyCart());
                },width: 50.w,height: 50.h),
                visibleRight: false),


        body: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 18.0.w),
          child: SingleChildScrollView(

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    navigateTo(context: context,widget: SearchScreenItemD());
                  },
                    child: textFieldSearch(isClose: true,enabled: false)),
                SizedBox(height: 16.h,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Recent Keywords", style: AppTextStyles.categoriesTextStyle),
                  ],
                ),
                SizedBox(height: 16.h,),
                SizedBox(
                  height: orientation==Orientation.portrait? 41.h:60.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                    itemBuilder: (context, index) =>GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedIndex = index; // تحديد العنصر عند الضغط عليه
                          });
                        },
                        child: category(label: recentKeyword[index], context: context,isSelected: _selectedIndex == index)) ,
                    itemCount: recentKeyword.length,
                  ),
                ),
                SizedBox(height: 16.h,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Suggested  chef", style: AppTextStyles.categoriesTextStyle),

                  ],
                ),
                SizedBox(height: 16.h,),
              //  if (orientation == Orientation.portrait)
                  Column(
                  children: [

                    ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                        itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                        separatorBuilder: (context, index) => chefCardRow(chef: chefsSuggested[index],context: context,onTap:  () {
                          navigateTo(widget: ChefDetails(),context: context);
                        }),
                        itemCount: chefsSuggested.length+1),
                  ],
                ),

                // if (orientation == Orientation.landscape)
                //   GridView.builder(
                //     shrinkWrap: true,
                //     physics: const NeverScrollableScrollPhysics(),
                //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                //       crossAxisCount:  2, // إذا الشاشة واسعة يظهر 3 أعمدة
                //       mainAxisSpacing: 1.h,
                //       crossAxisSpacing: 1.4,
                //
                //
                //     ),
                //     itemCount: chefsSuggested.length,
                //     itemBuilder: (context, index) =>chefCardRow(chef: chefsSuggested[index],context: context,onTap:  () {
                //       navigateTo(widget: ChefDetails(),context: context);
                //     }),
                //
                //   ),
              ],
            ),
          ),
        )
    );
  }
}
