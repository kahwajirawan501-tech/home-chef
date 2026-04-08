import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/Categories.dart';
import 'package:home_chef/delivery/cubit/cubit.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/cubit/cubit.dart';
import 'package:home_chef/user_screen/chef_view/cubit/states.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:home_chef/user_screen/component/item_food_search_component.dart';


class ChefDetails extends StatefulWidget {
  final  String? fullName;
  final String?idChef;
  final   String? profileImage;
  final String? description;
  final   List<Categories>? categories;
 final  address;
 final int? depositThreshold;
 final int ?depositPercentage;
final double?averageRating;
  const ChefDetails({super.key,
    this.fullName, this.profileImage,
    this.description, this.categories,
    this.address, required this.depositThreshold, this.depositPercentage,this.averageRating,required this.idChef});

  @override
  State<ChefDetails> createState() => _FooddetailsState();
}

class _FooddetailsState extends State<ChefDetails> {
  int _selectedIndex = 0;
   late String _selectedCategory;
  @override
  void initState() {
    super.initState();

    _selectedCategory= widget.categories![0].name.toString();
    ChefViewCubit.get(context).getMealsByCategoriesById(idCategories: widget.categories![0].sId.toString(),idChef: widget.idChef.toString());

  }


  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<ChefViewCubit,ChefViewStates>(
      listener: (context, state) {
       if(state is GetMealInformationByIdErrorState){
         showToast(text: state.error, state: ToastStates.SUCCESS);
       }
       if(state is GetMealsByCategoriesErrorState){
         showToast(text: state.error, state: ToastStates.SUCCESS);
       }
      },
      builder: (context, state) => WillPopScope(
        onWillPop: () async {
          if (CartCubit.get(context).cartList.isEmpty) {
            return true; // رجوع عادي
          } else {
            // الانتقال إلى السلة بدل الرجوع
            navigateTo(context: context, widget: MyCart(depositThreshold: widget.depositThreshold,depositPercentage: widget.depositPercentage,));
            return false; // لا ترجع، لأننا انتقلنا يدويًا
          }
        },
        child: Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar:appbar(
              orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Chef View".tr,style: AppTextStyles.searchTextStyle,),
        
                ],
              ), context: context,
              leadingWidget: Builder(
        
                  builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                    if(CartCubit.get(context).cartList.isEmpty)
                    {
                      Navigator.pop(context);
                    }
                    else{
                     navigateTo(context: context, widget:MyCart(depositThreshold: widget.depositThreshold,depositPercentage: widget.depositPercentage,));
                    }
                  },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
        
                    if(CartCubit.get(context).cartList.isEmpty)
                    {
                      Navigator.pop(context);
                    }
                    else{
                      navigateTo(context: context, widget:MyCart(depositThreshold: widget.depositThreshold,depositPercentage: widget.depositPercentage));
                    }
        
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
                        Center(
                          child: SizedBox(
                            width: 150.w,
                            height: 150.h,


                            child: CircleAvatar(
                              radius: 20.r,
                              backgroundColor: Colors.grey[200],
                              child: ClipOval(
                                child: widget.profileImage != null && widget.profileImage != ""
                                    ? Image.network(
                                  "$api${widget.profileImage}",
                                  fit: BoxFit.cover,
                                  
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      "assets/images/Image.png",
                                      fit: BoxFit.cover,
                                      width: 40.r,
                                      height: 40.r,
                                    );
                                  },
                                )
                                    : Image.asset(
                                  "assets/images/Image.png",
                                  fit: BoxFit.cover,
                                  width: 40.r,
                                  height: 40.r,
                                ),
                              ),
                            )

                          ),
                        ),

                        SizedBox(height: 16.h,),
                        Text(widget.fullName.toString()??" ",
                          style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(height: 4.h,),
                        Text(widget.description.toString()??" ",
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),


                      ],
                    ),
                  if (orientation == Orientation.landscape)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 80.w,
                          height: 150.h,
                          child:  CircleAvatar(
                            radius: 20.r
                            ,
                            backgroundImage:
                            widget.profileImage != null &&  widget.profileImage != ""?
                            NetworkImage("{$api${widget.profileImage}")
                                :
                            AssetImage(
                              "assets/images/Image.png", ),// صورة بديلة),
                          ),
                        ),
                        SizedBox(width: 8.w,),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.fullName.toString()??" ",
                                style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                              SizedBox(height: 4.h,),
                              Text(widget.description.toString()??" ",
                                style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
                              SizedBox(height: 16.h,),
                              Row(
                                children: [
                                  Icon(Icons.star_border_outlined, size: 20.spMin, color: AppColor.primaryColor),
                                  SizedBox(width: 4.w,),
                                  Text(widget.averageRating.toString()??" ", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map
        
                                ],
                              ),
        
                            ],
                          ),
                        ),
                        SizedBox(width: 4.h,),
        
                      ],
                    ),
                  SizedBox(height: 16.h,),
                  Text("Address".tr,
                    style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                  SizedBox(height: 4.h,),
        

                  FutureBuilder<String>(

                    future: getDetailedAddressFromLatLng(widget.address),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Text("Loading the location...".tr,style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,
                            fontWeight: FontWeight.normal),);
                      } else if (snapshot.hasError || snapshot.data == null) {
                        return Text("Failed to load the address".tr,style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,
                            fontWeight: FontWeight.normal),);
                      } else {
                        return Text("${snapshot.data!}",
                            style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,
                                fontWeight: FontWeight.normal));
                      }
                    },
                  ),
                  SizedBox(height: 16.h,),
                  if (orientation == Orientation.portrait)
        
                    Row(
                      children: [
                        Icon(Icons.star_border_outlined, size: 20.sp, color: AppColor.primaryColor),
                        SizedBox(width: 4.w,),
                        Text(widget.averageRating.toString()??" ", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map
        
                      ],
                    ),
                  SizedBox(height: 16.h,),
                  SizedBox(
                    height: 45.h,
        
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                      itemBuilder: (context, index) =>GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                              _selectedCategory=widget.categories![index].name.toString();
                              ChefViewCubit.get(context).getMealsByCategoriesById(
                                  idCategories: widget.categories![index].sId.toString(),idChef:  widget.idChef.toString());
                            });
                          },
                          child: category(label:widget.categories![index].name.toString(),
                              context: context, isSelected: _selectedIndex == index,
                              border: Border.all(width: 0.5.w,color: Colors.grey))),
                      itemCount:widget.categories!.length,
                    ),
                  ),
                  SizedBox(height: 16.h,),
                  ChefViewCubit.get(context).mealsByCategoriesChef.isEmpty
                      ?Text(""): Text("$_selectedCategory ("+"${ChefViewCubit.get(context).mealsByCategoriesChef.length}"+")",
                    style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch),
                  ),
        
                  SizedBox(height: 16.h,),

                  ConditionalBuilder(
                    condition: state is !GetMealsByCategoriesLoadingState,
                   builder: (context) =>ChefViewCubit.get(context).mealsByCategoriesChef.isEmpty?Center(
                     child: Column(
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         Icon(Icons.fastfood_outlined, size: 64.sp, color: AppColor.textColor2),
                         SizedBox(height: 10.h),
                         Text("No food items found".tr, style: TextStyle(color: AppColor.textColor2)),
                       ],
                     ),
                   ): ListView.separated(
                       shrinkWrap: true,
                       physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                       itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                       separatorBuilder: (context, index) =>
                           popularItemSearchFood(
                               food: ChefViewCubit.get(context).mealsByCategoriesChef[index]
                               ,context: context,
                               orientation: orientation,
                                chefName: widget.fullName,
                             chefAverageRating:ChefViewCubit.get(context).mealsByCategoriesChef[index].chefId!.averageChefRating,

                             fromScreen: "ChefDetails"
                           ),
                       itemCount:ChefViewCubit.get(context).mealsByCategoriesChef.length+1),
                    fallback:(context) => Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),) ,
                  )
        
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



