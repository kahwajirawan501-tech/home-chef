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
import 'package:home_chef/user_screen/drawer/drawer.dart';
import 'package:home_chef/user_screen/home/categoryModel.dart';
import 'package:home_chef/user_screen/home/chefModel.dart';
import 'package:home_chef/user_screen/search/search_screen.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  int _selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: appbar(
          orientation: orientation,
          title :Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('DELIVER TO',style: AppTextStyles.appBarTextStyle,),
          Text("Halal Lab Office", style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.appBarColors)),
        ],
      ) ,
          context: context,
          leadingWidget: Builder(

              builder: (context) =>menuDrawer(onTap:() => Scaffold.of(context).openDrawer(),)
          ),
          childActionsLeftPortrait: cart(onPressed: () {
            navigateTo(context: context,widget: MyCart());
          },),
          childActionsLeftLandscape: cart(onPressed: () {
            navigateTo(context: context,widget: MyCart());
          },width: 50.w,height: 50.h),
          visibleRight: false,
      ),
      drawer:  const DrawerScreen(),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 18.0.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text("Hey Halal, Good Afternoon!", style: TextStyle(color: HexColor("#1E1D1D"))),
              SizedBox(height: 16.h,),
              GestureDetector(
                onTap: () {
                  navigateTo(context: context,widget: SearchScreen());
                },
                  child: textFieldSearch(enabled: false)),
              SizedBox(height: 16.h,),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("All Categories", style: AppTextStyles.categoriesTextStyle),
                      ],
              ),
              SizedBox(height: 16.h,),
              SizedBox(
                height: orientation==Orientation.portrait? 40.h:50.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                  itemBuilder: (context, index) =>GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedIndex = index; // تحديد العنصر عند الضغط عليه
                        });
                      },
                      child: category(label: categories[index], context: context,isSelected: _selectedIndex == index)) ,
                  itemCount: categories.length,
                ),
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
              SizedBox(height: 16.h,),
              if (orientation == Orientation.portrait)
                ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                    itemBuilder: (context, index) => SizedBox(height: 8.h,),
                    separatorBuilder: (context, index) => chefCardColum(chef: chefs[index],context: context,onTap:  () {
                      navigateTo(context: context,widget: ChefDetails());
                    }),
                    itemCount: chefs.length+1),
              if (orientation == Orientation.landscape)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount:  2, // إذا الشاشة واسعة يظهر 3 أعمدة
                    mainAxisSpacing: 16.h,
                    crossAxisSpacing: 16.w,
                    childAspectRatio:1.1.h,
                  ),
                  itemCount: chefs.length,
                  itemBuilder: (context, index) => chefCardColum(chef: chefs[index],context: context,onTap:  () {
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

