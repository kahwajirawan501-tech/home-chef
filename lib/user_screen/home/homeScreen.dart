import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/network/connectivity_cubit/cubit.dart';
import 'package:home_chef/shared/network/connectivity_cubit/state.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/services/notification_service.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/splash_screen/cubit/states.dart';
import 'package:home_chef/user_screen/cart/cartForDepositInHome.dart';
import 'package:home_chef/user_screen/cart/my_cart.dart';
import 'package:home_chef/user_screen/chef_view/chef_detail.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/component/categories_component.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:home_chef/user_screen/component/chef_row_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/drawer.dart';
import 'package:home_chef/user_screen/home/cubit/cubit.dart';
import 'package:home_chef/user_screen/home/cubit/states.dart';
import 'package:home_chef/user_screen/search/search_screen.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {

  int _selectedIndex = 0;
 late String idCategories;
  bool offline = false;
  @override
  void initState() {
    super.initState();

    // تأكد من أن القائمة ليست فارغة قبل الوصول للعنصر الأول
    final categories = SplashCubit.get(context).categoriesList;
    if (categories.isNotEmpty) {
      idCategories = categories[0].sId.toString();
      SplashCubit.get(context).getChefsByCategories(idCategories: idCategories);
    }
    if(CacheHelper.getData(key:"role")=="user"){
      DrawerCubit.get(context).getAddressForUserBYId();
    }
  }


  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    TextEditingController _searchController = TextEditingController();

    return MultiBlocListener(


    listeners: [
        BlocListener<ConnectivityCubit, ConnectivityState>(
          listener: (context, state) {
            if (state is ConnectivityDisconnected) {
              showToast(text: "There is no internet connection.".tr, state: ToastStates.SUCCESS);
              setState(() {
                offline = true;
              });
            }
            if (state is ConnectivityConnected) {
              // أعِد طلب البيانات بمجرد عودة الاتصال
              showToast(text: "The internet has been connected.".tr, state: ToastStates.SUCCESS);

              setState(() {
                offline = false;

                final categories = SplashCubit.get(context).categoriesList;
                if (categories.isNotEmpty) {
                  final idCategories = categories[_selectedIndex].sId!;
                  SplashCubit.get(context).getChefsByCategories(idCategories: idCategories);
                }
              });
            }

          },
        ),
      ],
      child: BlocConsumer<SplashCubit,SplashStates>(

        listener: (context, state) {
          // if (state is GetCategoriesSuccessState) {
          //   if (SplashCubit.get(context).categoriesList.isNotEmpty) {
          //     idCategories = SplashCubit.get(context).categoriesList[0].sId!;
          //     SplashCubit.get(context).getChefsByCategories(idCategories: idCategories);
          //   }
          // }
          if(state is GetCategoriesErrorState){
            showToast(text: state.message, state: ToastStates.SUCCESS);
          }
          if(state is GetChefByCategoriesErrorState){
            showToast(text: state.message, state: ToastStates.SUCCESS);
          }
          if(state is UserInformationByIdErrorState){
            showToast(text: state.message, state: ToastStates.SUCCESS);
          }
        },
        builder:(context, state) {
          return  Stack(
            children: [
              Scaffold(
                  backgroundColor: AppColor.backgroundColor,
                  appBar: appbar(
                    orientation: orientation,
                    title :Column(
                  //    crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                       // Text("Home".tr,style: AppTextStyles.appBarTextStyle,),
                        Text('HomeChef', style: AppTextStyles.appBarTextStyle.copyWith(fontSize: 18)),
                      ],
                    ) ,
                    context: context,
                    leadingWidget: Builder(

                        builder: (context) =>menuDrawer(onTap:() => Scaffold.of(context).openDrawer(),)
                    ),

                    childActionsLeftPortrait: cart(onPressed: () {
                      navigateTo(context: context,widget: MyCartForDeposit());
                      // NotificationService().showTestNotification();


                    },),
                    childActionsLeftLandscape: cart(onPressed: () {
                     navigateTo(context: context,widget: MyCartForDeposit());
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
                          Text("Your journey to the delicious bite begins here".tr, style: TextStyle(color: HexColor("#1E1D1D"))),
                          SizedBox(height: 16.h,),
                          GestureDetector(
                              onTap: () {
                                navigateTo(context: context,widget: SearchScreen());
                              },
                              child: textFieldSearch(enabled: false,controller: _searchController)),
                          SizedBox(height: 16.h,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("All Categories".tr, style: AppTextStyles.categoriesTextStyle),
                            ],
                          ),
                          SizedBox(height: 16.h,),
                          SizedBox(
                            height: orientation==Orientation.portrait? 40.h:50.h,
                            child: ConditionalBuilder(
                              condition:state is !GetCategoriesLoadingState ,
                              builder:(context) =>ListView.separated(
                                scrollDirection: Axis.horizontal,
                                separatorBuilder: (context, index) => SizedBox(width: 8.w,),
                                itemBuilder: (context, index) =>GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _selectedIndex = index; //
                                        idCategories = SplashCubit.get(context).categoriesList[index].sId.toString();
                                        SplashCubit.get(context).getChefsByCategories(idCategories: idCategories);
                                      });
                                    },
                                    child: category(label: SplashCubit.get(context).categoriesList[index].name.toString(), context: context,isSelected: _selectedIndex == index)) ,
                                itemCount: SplashCubit.get(context).categoriesList.length,
                              ),
                              fallback:(context) => Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),) ,

                            ),
                          ),
                          SizedBox(height: 16.h,),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("chef".tr, style: AppTextStyles.categoriesTextStyle),
                            ],
                          ),
                          SizedBox(height: 8.h,),
                          ConditionalBuilder(
                              condition:  state is !GetChefByCategoriesLoadingState,
                              builder:(context) =>SplashCubit.get(context).chefByCategories.isNotEmpty? ListView.separated(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(), // منع التمرير الداخلي
                                  itemBuilder: (context, index) =>SizedBox(height: 8.h,),
                                  separatorBuilder: (context, index) =>
                                      chefCardRow(chef:SplashCubit.get(context).chefByCategories[index],context: context,onTap:  () {
                                    navigateTo(widget:
                                    ChefDetails(
                                      fullName: SplashCubit.get(context).chefByCategories[index].fullName,
                                      profileImage:SplashCubit.get(context).chefByCategories[index].profileImage ,
                                      address:LatLng(SplashCubit.get(context).chefByCategories[index].addresses![0].lat!, SplashCubit.get(context).chefByCategories[index].addresses![0].lng!),
                                      categories:SplashCubit.get(context).chefByCategories[index].categories,
                                      description:SplashCubit.get(context).chefByCategories[index].description ,
                                      depositThreshold: SplashCubit.get(context).chefByCategories[index].depositThreshold,
                                      depositPercentage: SplashCubit.get(context).chefByCategories[index].depositPercentage,
                                        averageRating:SplashCubit.get(context).chefByCategories[index].averageRating,
                                      idChef:SplashCubit.get(context).chefByCategories[index].sId ,
                                    ),context: context);
                                  }),
                                  itemCount:SplashCubit.get(context).chefByCategories.length+1): Center(child: Padding(
                                padding:  EdgeInsets.symmetric(horizontal:16.w,vertical: 16.h),
                                child: Text("not found".tr,style:AppTextStyles.textFieldStyle,),
                              ),) ,
                              fallback: (context) => Padding(
                                padding:  EdgeInsets.symmetric(vertical: 24.h),
                                child: Center(child: CircularProgressIndicator(color: AppColor.primaryColor,),),
                              )
                          ),



                        ],
                      ),
                    ),
                  )
              ),
              if (offline)
                Positioned.fill(
                  child: Container(
                    color: Colors.black54,
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.wifi_off, size: 80, color: Colors.white),
                        SizedBox(height: 16),
                        Text(
                          '${"There is no internet connection.".tr}\n${"Please check the network.".tr}',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white, fontSize: 18),
                          maxLines: 2,
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },

      ),
    );
  }
}

