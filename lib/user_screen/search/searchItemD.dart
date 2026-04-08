import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/chef_by_categories_Model.dart';
import 'package:home_chef/Model/meals_by_categories_Model.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/chef_colum_component.dart';
import 'package:home_chef/user_screen/component/chef_row_component.dart';
import 'package:home_chef/user_screen/filter/FilterOptions.dart';
import 'package:home_chef/user_screen/filter/filter_screen.dart';
import 'package:home_chef/user_screen/food_details/foodDetails.dart';
import 'package:home_chef/user_screen/search/cubit/cubit.dart';
import 'package:home_chef/user_screen/search/cubit/states.dart';
import '../component/item_food_search_component.dart'
    show popularItemSearchFood;

class SearchScreenItemD extends StatefulWidget {
  final String searchKeyword;
  final String type;

  const SearchScreenItemD({
    super.key,
    required this.searchKeyword,
    required this.type,
  });

  @override
  State<SearchScreenItemD> createState() => _SearchScreenItemDState();
}

class _SearchScreenItemDState extends State<SearchScreenItemD> {
  FilterOptions? _filters;

  Future<void> openFilter() async {
    final result = await showDialog<FilterOptions>(
      context: context,
      builder:
          (_) => FilterScreen(
            type: widget.type, // "meal" أو "chef"
            initial: _filters, // ← مهم تمرير القيم الحالية
          ),
    );

    if (result != null) {
      setState(() => _filters = result);
    }
  }

  List<MealsByCategoriesModel> get filteredMeals {
    if (_filters == null || !_filters!.hasAny) {
      return SearchCubit.get(context).searchMeals;
    }

    final f = _filters!;
    final meals = SearchCubit.get(context).searchMeals;

    return meals.where((m) {
      final rating = m.averageRating ?? 0.0;
      final price = m.price ?? 0;

      final okRating = f.minRating == null ? true : rating >= f.minRating!;
      final okPriceMin = f.minPrice == null ? true : price >= f.minPrice!;
      final okPriceMax = f.maxPrice == null ? true : price <= f.maxPrice!;

      return okRating && okPriceMin && okPriceMax;
    }).toList();
  }

  List<ChefByCategoriesModel> get filteredChefs {
    final f = _filters;
    final chefs = SearchCubit.get(context).searchChef;

    if (f == null || f.minRating == null) return chefs;

    return chefs.where((c) {
      final rating = c.averageRating ?? 0.0;
      return rating >= f.minRating!;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<SearchCubit, SearchStates>(
      listener: (context, state) {
        if (state is SearchChefOrDishesErrorState) {
          showToast(text: state.error, state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) {
        final chefs = filteredChefs;
        final meals = filteredMeals;
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColor.backgroundColor,
              appBar: appbar(
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: HexColor("#ECF0F4"),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.searchKeyword,
                            style: AppTextStyles.appBarTextStyle.copyWith(
                              color: AppColor.textColorSearch,
                            ),
                          ),
                          Icon(
                            Icons.arrow_drop_down,
                            color: AppColor.primaryColor,
                          ),
                        ],
                      ),
                    ),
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
                childActionsRightPortrait: filter(onTap: openFilter),
                childActionsRightLandscape: filter(
                  onTap: openFilter,
                  height: 50.h,
                  width: 50.h,
                ),

                visibleRight: true,
              ),

              body: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.0.w),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (widget.type == "meal") ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Popular Meals".tr,
                              style: AppTextStyles.categoriesTextStyle,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        ConditionalBuilder(
                            condition: state is !SearchChefOrDishesLoadingState,
                            builder: (context) =>meals.isNotEmpty? ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: meals.length,
                              itemBuilder:
                                  (context, index) => popularItemSearchFood(
                                food: meals[index],
                                context: context,
                                orientation: orientation,
                                chefName: null,
                                fromScreen: "SearchScreenItemD",
                                chefAverageRating:
                                meals[index]
                                    .chefId
                                    ?.averageChefRating, // null-safe
                              ),
                              separatorBuilder:
                                  (context, index) => SizedBox(height: 8.h),
                            ):Padding(
                              padding: EdgeInsets.symmetric(vertical: 24.h),
                              child: Center(
                                child: Text("No meals match your filters".tr),
                              ),
                            ),
                            fallback: (context) => SizedBox(),
                        ),


                        SizedBox(height: 16.h),
                      ],

                      if (widget.type == "chef") ...[
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Popular chef".tr,
                              style: AppTextStyles.categoriesTextStyle,
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        ConditionalBuilder(
                          condition: state is !SearchChefOrDishesLoadingState,
                          builder: (context) =>chefs.isNotEmpty?   ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: chefs.length,
                            itemBuilder:
                                (context, index) => chefCardRow(
                              chef: chefs[index],
                              context: context,
                              onTap: () {
                                final addrList = chefs[index].addresses;
                                final hasAddr =
                                    addrList != null &&
                                        addrList.isNotEmpty &&
                                        addrList[0].lat != null &&
                                        addrList[0].lng != null;

                                if (!hasAddr) {
                                  showToast(
                                    text: "Address not available".tr,
                                    state: ToastStates.WARNING,
                                  );
                                  return;
                                }

                                navigateTo(
                                  widget: ChefDetails(
                                    fullName: chefs[index].fullName,
                                    profileImage: chefs[index].profileImage,
                                    address: LatLng(
                                      addrList[0].lat!,
                                      addrList[0].lng!,
                                    ),
                                    categories: chefs[index].categories,
                                    description: chefs[index].description,
                                    depositThreshold:
                                    chefs[index].depositThreshold,
                                    depositPercentage:
                                    chefs[index].depositPercentage,
                                    averageRating:
                                    chefs[index].averageRating,
                                    idChef: chefs[index].sId,
                                  ),
                                  context: context,
                                );
                              },
                            ),
                            separatorBuilder:
                                (context, index) => SizedBox(height: 8.h),
                          ):Padding(
                            padding: EdgeInsets.symmetric(vertical: 24.h),
                            child: Center(
                              child: Text("No chefs match your filters".tr),
                            ),
                          ),
                          fallback: (context) => SizedBox(),
                        ),


                        SizedBox(height: 16.h),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (state is SearchChefOrDishesLoadingState)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.primaryColor,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
