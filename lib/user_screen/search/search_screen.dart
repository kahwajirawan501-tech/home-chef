import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart' show ConditionalBuilder;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:home_chef/user_screen/component/suggestedChefComponent.dart';
import 'package:home_chef/user_screen/filter/filter_screen.dart';
import 'package:home_chef/user_screen/search/SearchHistoryManager.dart';
import 'package:home_chef/user_screen/search/cubit/cubit.dart';
import 'package:home_chef/user_screen/search/cubit/states.dart';
import 'package:home_chef/user_screen/search/recent_keywordsModel.dart';
import 'package:home_chef/user_screen/search/searchItemD.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController _searchController = TextEditingController();

  List<String> recentKeywords = [];
  int _selectedIndex = -1;
  @override
  void initState() {
    super.initState();
    loadRecentKeywords();
  }
  void loadRecentKeywords() async {
    final keywords = await SearchHistoryManager.getKeywords();
    setState(() {
      recentKeywords = keywords;
    });
  }

  void handleSearch(String keyword) async {
    final trimmed = keyword.trim();
    if (trimmed.isEmpty) return;

    // قم بتنفيذ البحث
    SearchCubit.get(context).getSearch(searchText: trimmed);

    // أضف الكلمة إلى سجل البحث
    await SearchHistoryManager.addKeyword(trimmed);

    // إعادة تحميل القائمة
    loadRecentKeywords();

    // اختيار جديد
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
              // childActionsLeftPortrait:cart() ,
              // childActionsLeftLandscape:cart(onPressed: () {
              //   navigateTo(context: context,widget: MyCart());
              // },width: 50.w,height: 50.h),,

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
                );            },height: 50.h,width: 50.h),
              visibleRight: true),


          body: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 18.0.w),
            child: SingleChildScrollView(

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                textFieldSearch(
                isClose: true,
                enabled: true,
                controller: _searchController,
                onSubmitted: (keyword) {
                  final trimmed = keyword.trim();
                  if (trimmed.isNotEmpty) {
                    handleSearch(trimmed);
                    navigateTo(
                      context: context,
                      widget: SearchScreenItemD(searchKeyword: trimmed,),
                    );
                    _searchController.clear();
                  }
                },
                onPressed: () {
                  _searchController.clear(); // فقط احذف النص عند الضغط على زر الإغلاق
                },
                onChanged: (value) {
                  SearchCubit.get(context).getSearch(searchText: value);
                },
              ),


                  SizedBox(height: 16.h,),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Recent Keywords".tr, style: AppTextStyles.categoriesTextStyle),
                    ],
                  ),
                  SizedBox(height: 16.h,),
                  SizedBox(
                    height: orientation==Orientation.portrait? 41.h:60.h,
                    child:recentKeywords.isNotEmpty? ListView.separated (
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                      itemBuilder:(context, index) {
                        final keyword = recentKeywords[index];

                        return GestureDetector(
                            onTap: () {
                              _searchController.text = keyword;
                              handleSearch(keyword);

                              navigateTo(
                                context: context,
                                widget: SearchScreenItemD(searchKeyword: keyword,),
                              );

                              setState(() {
                                _selectedIndex = index;
                              });
                            },

                            child: category(label: recentKeywords[index], context: context,isSelected: _selectedIndex == index));
                      },
                      itemCount:  recentKeywords.length,
                    ):Center(child: Text("not found".tr,style:AppTextStyles.textFieldStyle,)),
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
                      ConditionalBuilder(
                          condition:  state is !SuggestedChefLoadingState,
                          builder:(context) =>SearchCubit.get(context).suggestedChefModel.isNotEmpty? ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                              itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                              separatorBuilder: (context, index) => chefCardRow(chef:SearchCubit.get(context).suggestedChefModel[index],context: context,onTap:  () {
                                navigateTo(widget:
                                ChefDetails(
                                  fullName: SearchCubit.get(context).suggestedChefModel[index].fullName,
                                  profileImage:SearchCubit.get(context).suggestedChefModel[index].profileImage ,
                                  address:SearchCubit.get(context).suggestedChefModel[index].address ,
                                  categories:SearchCubit.get(context).suggestedChefModel[index].categories,
                                  description:SearchCubit.get(context).suggestedChefModel[index].description ,
                                  depositThreshold: SearchCubit.get(context).suggestedChefModel[index].depositThreshold,
                                  depositPercentage:SearchCubit.get(context).suggestedChefModel[index].depositPercentage ,
                                ),context: context);
                              }),
                              itemCount:SearchCubit.get(context).suggestedChefModel.length+1): Center(child: Padding(
                            padding:  EdgeInsets.symmetric(horizontal:16.w,vertical: 16.h),
                            child: Text("not found".tr,style:AppTextStyles.textFieldStyle,),
                          )),
                          fallback: (context) => Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),)
                      ),
                    ],
                  ),


                ],
              ),
            ),
          )
      ),
    );
  }
}
