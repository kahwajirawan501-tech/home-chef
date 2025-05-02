import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/foodModel.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:home_chef/user_screen/component/popular_item_search_food_component.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/food_details/foodDetailsReady.dart';
import 'package:home_chef/user_screen/home/categoryModel.dart';
import 'package:home_chef/user_screen/search/popularSearchModel.dart';

class ChefDetails extends StatefulWidget {
  const ChefDetails({super.key});

  @override
  State<ChefDetails> createState() => _FooddetailsState();
}

class _FooddetailsState extends State<ChefDetails> {
  int _selectedIndex = 0;
  late String _selectedCategory;
  List<Map<String, dynamic>> _selectedItems = [];
  @override
  void initState() {
    super.initState();

    if (food.isNotEmpty) {
      _selectedCategory = food.keys.first;
      _selectedItems = food[_selectedCategory] ?? [];
    } else {
      _selectedCategory = ""; // أو أي قيمة آمنة
      _selectedItems = [];
    }
  }


  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar:appbar(
          orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Chef View',style: AppTextStyles.searchTextStyle,),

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



      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (orientation == Orientation.portrait)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 200.h,
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(25.r)),
                      child: Image(
                        image: AssetImage( "assets/images/cheff.png", ),// صورة بديلة),
                        fit: BoxFit.cover,

                      ),
                    ),
                  ),

                  SizedBox(height: 16.h,),
                  Text("Spicy chef",
                    style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                  SizedBox(height: 4.h,),
                  Text("Maecenas sed diam eget risus varius blandit sit amet non magna."
                      " Integer posuere erat a ante venenatis dapibus posuere velit aliquet.",
                    style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
                  SizedBox(height: 16.h,),
                  Row(
                    children: [
                      Icon(Icons.star_border_outlined, size: 20.sp, color: AppColor.primaryColor),
                      SizedBox(width: 4.w,),
                      Text("6.9", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map

                    ],
                  ),
                  SizedBox(height: 16.h,),
                  Text("description",
                    style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                  SizedBox(height: 4.h,),
                  Text("Prosciutto e funghi is a pizza variety .",
                    style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
                ],
              ),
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
                        borderRadius: BorderRadius.all(Radius.circular(25.r)),
                        child: Image(
                          image: AssetImage( "assets/images/cheff.png", ),// صورة بديلة),
                          fit: BoxFit.cover,

                        ),
                      ),
                    ),

                  ),
                  SizedBox(width: 8.w,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Spicy chef",
                          style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(height: 4.h,),
                        Text("Maecenas sed diam eget risus varius blandit sit amet non magna."
                            " Integer posuere erat a ante venenatis dapibus posuere velit aliquet.",
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
                        SizedBox(height: 16.h,),
                        Row(
                          children: [
                            Icon(Icons.star_border_outlined, size: 20.spMin, color: AppColor.primaryColor),
                            SizedBox(width: 4.w,),
                            Text("6.9", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map

                          ],
                        ),

                      ],
                    ),
                  ),
                  SizedBox(width: 4.h,),

                ],
              ),
              SizedBox(height: 16.h,),
              Text("description",
                style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
              SizedBox(height: 4.h,),
              Text("Prosciutto e funghi is a pizza variety .",
                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
              SizedBox(height: 16.h,),
              SizedBox(height: 16.h,),
              SizedBox(
                height: 40.h,

                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                  itemBuilder: (context, index) =>GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                        _selectedCategory = food.keys.toList()[index];
                        _selectedItems = food[_selectedCategory] ?? [];
                      });
                    },
                    child: category(label: food.keys.toList()[index],context: context, isSelected: _selectedIndex == index,border: Border.all(width: 0.5.w,color: Colors.grey))),
                    itemCount: food.length,
                ),
              ),
              SizedBox(height: 16.h,),
              _selectedItems.isEmpty
                  ?Text(""): Text("$_selectedCategory ("+"${_selectedItems.length}"+")",
                style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch),
              ),


              SizedBox(height: 16.h,),
              _selectedItems.isEmpty
                  ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.fastfood_outlined, size: 64.sp, color: Colors.grey),
                    SizedBox(height: 10.h),
                    Text("No food items found", style: TextStyle(color: Colors.grey)),
                  ],
                ),
              )
              // رسالة بديلة
                  :orientation == Orientation.portrait?
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: screenWidth > 600.w ? 4 : 2, // إذا الشاشة واسعة يظهر 3 أعمدة
                  mainAxisSpacing: 16.h,
                  crossAxisSpacing: 16.w,
                  childAspectRatio: screenWidth > 600.w ? 0.9 : 0.9,

                ),
                  itemCount: _selectedItems.length,
                  itemBuilder: (context, index) =>
                      popularItemSearchFood(food: _selectedItems[index],context: context,orientation: orientation),

              ):GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:  3, // إذا الشاشة واسعة يظهر 3 أعمدة
                  mainAxisSpacing: 8.h,
                  crossAxisSpacing: 32.w,

                ),
                itemCount: _selectedItems.length,
                itemBuilder: (context, index) => popularItemSearchFood(food: _selectedItems[index],context: context,orientation: orientation),

              ),
            ],
          ),
        ),
      ),
    );
  }
}



