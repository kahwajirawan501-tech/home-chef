import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/Model/CartMealModel.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/cart/cubit/cubit.dart';
import 'package:home_chef/user_screen/cart/cubit/states.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/food_details/image_slider.dart';

class FoodDetails extends StatefulWidget {
  final String? name;
  final  List<String>? photos;
  final int? price;
  final  bool? pickUp;
  final  bool? delivery;
  final  bool? direct;
  final  bool? notdirect;
  final  String? ingredients;
  final  String? details;
  final String? chefName;
  final String ?idMeals;
  final String fromScreen;
  final int depositThreshold;
  final int depositPercentage;
  final double averageRating;
  final double chefAverageRating;
  const FoodDetails({super.key,
    this.name, this.photos, this.price,
    this.pickUp, this.delivery, this.direct, this.notdirect,
    this.ingredients, this.details, this.chefName, this.idMeals, required this.fromScreen,
    required this.depositThreshold, required this.depositPercentage,
    required this.averageRating,required this.chefAverageRating});

  @override
  State<FoodDetails> createState() => _FooddetailsState();
}

class _FooddetailsState extends State<FoodDetails> {
  var not=TextEditingController();
  int quantity = 1;
  late int totalPrice;
  bool showReviews = false; // 🔹 للتحكم في ظهور الريفيو

  @override
  void initState() {
    super.initState();
    totalPrice = widget.price!;
   CartCubit.get(context).getReviewForMeal(idMeals: widget.idMeals!);
    // if(CacheHelper.getData(key: "depositThreshold")==null){
    //   CacheHelper.saveData(key: "depositThreshold", value: widget.depositThreshold);
    //
    // }
  }

  void _incrementQuantity() {
    setState(() {
      quantity++;
      totalPrice = widget.price!+totalPrice;
    });
  }

  void _decrementQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
        totalPrice = totalPrice-widget.price! ;
      });
    }
  }
  @override
  Widget build(BuildContext context) {

    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<CartCubit, CartStates>(
      listener: (context, state) {
        if (state is CartSuccessState) {
          showToast(text: "The meal has been added to the cart.".tr, state: ToastStates.SUCCESS);
          if (widget.fromScreen == "SearchScreenItemD") {
navigateTo(context: context,widget: MyCart(depositThreshold: widget.depositThreshold
    ,depositPercentage: widget.depositPercentage));
             }//SearchScreen
          else if(widget.fromScreen == "SearchScreen"){
            navigateTo(context: context,
                widget: MyCart(depositThreshold: widget.depositThreshold,depositPercentage: widget.depositPercentage));

          }
          else if (widget.fromScreen == "ChefDetails") {

            Navigator.pop(context);

          }

        } else if (state is CartErrorState) {
          showToast(text: "${"Failed to add:".tr}${state.error}", state: ToastStates.SUCCESS);
      }
      },
      builder: (context, state) {
        var cubit = CartCubit.get(context);

        return  Stack(
          children: [
            Scaffold(
                backgroundColor: AppColor.backgroundColor,
                appBar:
                appbar(
                    orientation: orientation,
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Details".tr,style: AppTextStyles.searchTextStyle,),

                      ],
                    ), context: context,
                    leadingWidget: Builder(

                        builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                          if(CartCubit.get(context).cartList.isEmpty)
                          {
                            Navigator.pop(context);
                          }
                          else{
                            navigateTo(context: context, widget:MyCart(depositThreshold: widget.depositThreshold,depositPercentage: widget.depositPercentage));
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

                bottomNavigationBar:
                orientation == Orientation.portrait? Container(
                  decoration: BoxDecoration(
                      color: AppColor.boxColors,
                      borderRadius: BorderRadius.only(topLeft: Radius.circular(30.r),topRight: Radius.circular(30.r))

                  ),
                  child: Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.0.h),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(totalPrice.toString(), style: AppTextStyles.priceTextStyle),
                            Counter(
                                onTapAdd:_incrementQuantity ,onTapMin:_decrementQuantity,text: quantity.toString()),

                          ],),
                        SizedBox(height: 16.h,),
                        Padding(
                          padding:  EdgeInsets.symmetric( horizontal: 16.w),
                          child: button(onPressed: () {
                            print("CartMealModel");
                            final meal = CartMealModel(
                                name: widget.name,
                                photos: widget.photos,
                                price: widget.price,
                                pickUp: widget.pickUp,
                                delivery: widget.delivery,
                                direct: widget.direct,
                                notdirect: widget.notdirect,
                                ingredients: widget.ingredients,
                                details: widget.details,
                                chefName: widget.chefName,
                                idMeals: widget.idMeals,
                                note: not.text,
                                quantity: quantity,
                                totalPrice: totalPrice
                            );

                            CartCubit.get(context).addMealToCart(meal);
                          }, text: "Add to cart".tr),
                        )

                      ],
                    ),
                  ),
                ):SizedBox(),
                body:
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical: 16.h),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(child: ImageSlider(imagePaths: widget.photos,)),

                          ],

                        ),
                        SizedBox(height: 16.h,),
                        Container(

                            padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                border: Border.all(strokeAlign: 1.0,color: Colors.grey)
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,

                              children: [
                                Text(widget.chefName.toString(),style:
                                AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,
                                    fontWeight: FontWeight.normal),),
                                Spacer(),
                                Row(
                                  children: [
                                    Icon(Icons.star_border_outlined, size: 20.spMin, color: AppColor.primaryColor),
                                    SizedBox(width: 4.w,),
                                    Text(widget.chefAverageRating.toString(), style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold,color: AppColor.textColor1),), // استخدام "range" من الـ Map

                                  ],
                                ),
                              ],
                            )),
                        SizedBox(height: 16.h,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(widget.name.toString(),
                                style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch
                                    ,fontWeight: FontWeight.bold),),
                            ),
                            Spacer(),
                            Text(widget.price.toString(),
                              style: AppTextStyles.categoriesTextStyle.copyWith(color: AppColor.textColorSearch
                                  ,fontWeight: FontWeight.bold),),
                          ],
                        ),
                        SizedBox(height: 4.h,),
                        Text("Ingredients".tr,
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(height: 4.h,),
                        Text(widget.ingredients.toString(),
                          style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorCategories,
                              fontWeight: FontWeight.normal),),
                        SizedBox(height: 4.h,),
                        Text("Detail".tr,
                          style: AppTextStyles.buttonTextStyle.copyWith
                            (color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),
                        SizedBox(height: 4.h,),

                        Text(widget.details.toString(),
                          style: AppTextStyles.buttonTextStyle.copyWith
                            (color: AppColor.textColorCategories,fontWeight: FontWeight.normal),),
                        SizedBox(height: 16.h,),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Any special request ?".tr,
                              style: AppTextStyles.buttonTextStyle.copyWith(color: AppColor.textColorSearch,fontWeight: FontWeight.bold),),

                            SizedBox(height: 16.h,),
                            defaultTextFieldLog(
                              controller: not,
                              type: TextInputType.text,
                              hint: "any thing ..".tr,
                              validate: (String? value) {
                                if (value!.isEmpty) {
                                  return "not must not be empty".tr;
                                }

                                return null;
                              },
                            ),
                          ],

                        ),
                        //add review
                        SizedBox(height: 16.h,),

                        TextButton(
                          onPressed: () {
                            CartCubit.get(context).getReviewForMeal(idMeals: widget.idMeals!);

                            setState(() {
                              showReviews = !showReviews;
                            });
                          },
                          child: Text(
                            showReviews ? "< Hide Reviews".tr : "< See Reviews".tr,
                              style: AppTextStyles.buttonTextStyle.copyWith
                                (color: AppColor.textColorSearch,fontWeight: FontWeight.bold)
                          ),
                        ),

                        // 🔹 عرض الريفيوهات
                        if (showReviews)
                          state is GetReviewMealLoadingState
                              ? Center(child: CircularProgressIndicator(color: AppColor.primaryColor,))
                              : cubit.review.isEmpty
                              ? Center(child: Text("No reviews yet".tr))
                              : ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: cubit.review.length,
                            itemBuilder: (context, index) {
                              final reviewObj = cubit.review[index];

                              // التأكد من أن التعليق غير فارغ
                              if (reviewObj.comment == null || reviewObj.comment!.isEmpty) {
                                return SizedBox();  // إذا كانت القيمة فارغة، لا نعرض المراجعة
                              }

                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                                child: Text(
                                  reviewObj.comment ?? "No comment",  // التعامل مع القيم null
                                  style: AppTextStyles.buttonTextStyle.copyWith(
                                      color: AppColor.textColorCategories,
                                      fontWeight: FontWeight.normal),
                                ),
                              );
                            },
                          ),

                        SizedBox(height: 24.h,),
                        if( orientation == Orientation.landscape)
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Text(totalPrice.toString(), style: AppTextStyles.categoriesTextStyle),
                                  Spacer(),
                                  Counter(width: 70.w,height: 50.h,
                                      onTapAdd:_incrementQuantity ,onTapMin:_decrementQuantity,text: quantity.toString()),

                                ],),
                              SizedBox(height: 16.h,),
                              SizedBox(
                                width: 300.w,
                                child: button(onPressed: () {
                                  if(CacheHelper.getData(key: "accessToken")!=null
                                      &&CacheHelper.getData(key: "role")=="user") {
                                    print("CartMealModel");
                                    final meal = CartMealModel(
                                        name: widget.name,
                                        photos: widget.photos,
                                        price: widget.price,
                                        pickUp: widget.pickUp,
                                        delivery: widget.delivery,
                                        direct: widget.direct,
                                        notdirect: widget.notdirect,
                                        ingredients: widget.ingredients,
                                        details: widget.details,
                                        chefName: widget.chefName,
                                        idMeals: widget.idMeals,
                                        note: not.text,
                                        quantity: quantity,
                                        totalPrice: totalPrice
                                    );

                                    CartCubit.get(context).addMealToCart(meal);
                                  }
                                  else{
                                    showToast(text: "You need to create an account first.".tr, state: ToastStates.SUCCESS);

                                  }
                                }, text: "Add to cart".tr),
                              ),
                              SizedBox(height: 16.h,),


                            ],
                          ),
                      ],
                    ),
                  ),
                )

            ),
            if (state is CartLoadingState)
              Container(
                color: Colors.black.withOpacity(0.3),
                child: Center(
                  child: CircularProgressIndicator(color: AppColor.primaryColor,),
                ),
              ),
          ],
        );
      },
    );
  }

}
