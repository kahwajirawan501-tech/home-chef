import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart' show ConditionalBuilder;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:home_chef/user_screen/component/item_food_search_component.dart';
import 'package:home_chef/user_screen/component/suggestedChefComponent.dart';
import 'package:home_chef/user_screen/filter/filter_screen.dart';
import 'package:home_chef/user_screen/search/SearchHistoryManager.dart';
import 'package:home_chef/user_screen/search/cubit/cubit.dart';
import 'package:home_chef/user_screen/search/cubit/states.dart';
import 'package:home_chef/user_screen/search/searchItemD.dart';
import 'package:home_chef/user_screen/search/utils.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();
  int _selectedIndexType = 0;

  List<Map<String, String>> recentSearches = [];
  int _selectedIndex = -1;
  @override
  void initState() {
    super.initState();

    loadRecentKeywords();
    SearchCubit.get(context).getChefsSuggested();
  }
  void loadRecentKeywords() async {
    final searches = await SearchHistoryManager.getSearches();
    setState(() {
      recentSearches = searches;
    });
  }


  void handleSearch(String keyword) async {
    final trimmed = keyword.trim();
    if (trimmed.isEmpty) return;

    final currentTypeKey = typeKeys[_selectedIndexType]; // 'meal' أو 'chef'

    // تنفيذ البحث
    SearchCubit.get(context).getSearch(
      searchText: trimmed,
      type: currentTypeKey,
    );

    // إضافة للسجل
    await SearchHistoryManager.addSearch(trimmed, currentTypeKey);

    // تحديث القائمة
    loadRecentKeywords();

    setState(() {
      _selectedIndex = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
   final Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SearchCubit,SearchStates>(
      listener: (context, state) {
if(state is SuggestedChefErrorState ){
  showToast(text: state.message, state: ToastStates.SUCCESS);
}

      },
      builder: (context, state) => Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar:
          appbar(orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Search".tr,style: AppTextStyles.searchTextStyle,),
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



              visibleRight: false),


          body: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 18.0.w),
            child: SingleChildScrollView(

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                 SizedBox(
                    height: 26.h,

                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                        itemCount: typeKeys.length,
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
                            setState(() => _selectedIndexType = index);
                          },
                          child: _typeSearch(
                            typeLabel(typeKeys[index]), // ← عرض مترجم فقط
                            context,
                            isSelected: _selectedIndexType == index,
                          ),
                        ),

                    ),
                  ),
                  SizedBox(height: 16.h,),

                  textFieldSearch(
                isClose: true,
                enabled: true,
                controller: _searchController,
                onSubmitted: (keyword) {
                  final trimmed = keyword.trim();
                  final currentTypeKey = typeKeys[_selectedIndexType];
                  if (trimmed.isNotEmpty) {
                    handleSearch(trimmed);

                    navigateTo(
                      context: context,
                      widget: SearchScreenItemD(searchKeyword: trimmed,type:currentTypeKey ),
                    );
                    _searchController.clear();
                  }
                },
                onPressed: () {
                  _searchController.clear(); // فقط احذف النص عند الضغط على زر الإغلاق
                },
                onChanged: (value) {
                  final currentTypeKey = typeKeys[_selectedIndexType];

                  SearchCubit.get(context).getSearch(searchText: value,type:currentTypeKey);
                },
              ),


                  SizedBox(height: 16.h,),

                  if (recentSearches.isNotEmpty) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("The previous research".tr, style: AppTextStyles.categoriesTextStyle),

                      ],
                    ),
                    SizedBox(height: 16.h,),

                    SizedBox(
                      height: orientation == Orientation.portrait ? 41.h : 60.h,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        separatorBuilder: (_, __) => SizedBox(width: 8.w),
                        itemCount: recentSearches.length,
                        itemBuilder: (context, index) {
                          final item = recentSearches[index];
                          final keyword = item['keyword'] ?? '';
                          final typeKey = item['type'] ?? kMeal; // مخزّن خام

                          return GestureDetector(
                            onTap: () {
                              _searchController.text = keyword;
                              setState(() {
                                _selectedIndexType =  typeKeys.indexOf(typeKey);
                                _selectedIndex = index;
                              });
                              handleSearch(keyword);
                              navigateTo(
                                context: context,
                                widget: SearchScreenItemD(searchKeyword: keyword,type:typeKey ,),
                              );
                            },
                            child: category(
                              label: keyword, // عرض الكلمة فقط
                              context: context,
                              isSelected: _selectedIndex == index,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 16.h,),

                  ]

                  ,
                  if(CacheHelper.getData(key: "accessToken")!=null)...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Suggested meals".tr, style: AppTextStyles.categoriesTextStyle),

                    ],
                  ),
                  SizedBox(height: 16.h,),
                  Column(
                    children: [
                      ConditionalBuilder(
                          condition:  state is !SuggestedChefLoadingState,
                          builder:(context) =>SearchCubit.get(context).suggestedMealsModel.isNotEmpty? ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                              itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                              separatorBuilder: (context, index) =>
                                  popularItemSearchFood(
                                      food: SearchCubit.get(context).suggestedMealsModel[index]
                                      ,context: context,
                                      orientation: orientation,
                                      chefName: SearchCubit.get(context).suggestedMealsModel[index].chefId!.fullName,
                                      chefAverageRating:SearchCubit.get(context).suggestedMealsModel[index].chefId!.averageChefRating,

                                      fromScreen: "SearchScreen"
                                  ),
                              itemCount:SearchCubit.get(context).suggestedMealsModel.length+1): Center(child: Padding(
                            padding:  EdgeInsets.symmetric(horizontal:16.w,vertical: 16.h),
                            child: Text("not found".tr,style:AppTextStyles.textFieldStyle,),
                          )),
                          fallback: (context) => Padding(
                            padding:  EdgeInsets. symmetric(vertical:34.h),
                            child: Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),),
                          )
                      ),
                    ],
                  ),
                  ]



                ],
              ),
            ),
          )
      ),
    );
  }
  Widget _typeSearch(String label, context, {bool isSelected = false}) {
    return Container(
     padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 4.h),
      decoration: BoxDecoration(
        color: isSelected ? AppColor.primaryColor : Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: HexColor("#D9D9D9")),
      ),
      alignment: Alignment.center, // يجعل النص في منتصف الكونتينر عموديًا وأفقيًا
      child: Text(
        label,
        style: AppTextStyles.bodyTextStyle.copyWith(
          fontSize: 12,
          color: isSelected ? AppColor.backgroundColor : AppColor.textColor1,
        ),
      ),
    );

}

}
