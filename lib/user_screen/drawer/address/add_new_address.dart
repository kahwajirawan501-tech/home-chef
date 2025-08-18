import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/address/lableModel.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';

class AddNewAddress extends StatefulWidget {
  const AddNewAddress({super.key});

  @override
  State<AddNewAddress> createState() => _AddNewAddressState();
}


class _AddNewAddressState extends State<AddNewAddress>with WidgetsBindingObserver  {

  var address = TextEditingController();
  var appartment = TextEditingController();
  var other = TextEditingController();
  var formKey = GlobalKey<FormState>();

  int _selectedIndex = -1;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // ✅

    DrawerCubit.get(context).getCurrentLocation(context);
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    if (state == AppLifecycleState.resumed) {
      await Future.delayed(const Duration(milliseconds: 400));
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (enabled) {
        DrawerCubit.get(context).getCurrentLocation(context);
      }
      // إذا ما زالت غير مفعلة → ما تفتح الديالوج مرة ثانية هنا
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DrawerCubit,DrawerStates>(
      listener:(context, state) {
        if(state is AddAddressSucssessfullStateStates){
          showToast(text:state.deliveryAvailable?"The address has been added successfully.".tr:"This location is not currently available for delivery in our app.".tr, state: ToastStates.SUCCESS);

          Navigator.pop(context);
         DrawerCubit.get(context).getAddressForUserBYId();

        }
        else if(state is AddAddressErrorStateStates){
          showToast(text:"${"The address was not added successfully.".tr}\n${state.message}", state: ToastStates.EROOR);

        }
      } ,
      builder: (context, state) => Stack(
        children: [
          Scaffold(
              backgroundColor: AppColor.backgroundColor,
              appBar:
              appbar(
                  orientation: orientation,
                  toolbarHeight:orientation == Orientation.portrait? 300.h:double.maxFinite  ,
                  title:SizedBox(), context: context,
                  flexibleSpace: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        color: Colors.blueGrey[100], // مكان الخريطة (تقدر تحط ماب حقيقية)
                      ),
                  GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: DrawerCubit.get(context).selectedLocation ?? LatLng(33.5138, 36.2765), // إذا لم يُحدَّد موقع بعد
                      zoom: 14,
                    ),
                    onMapCreated: (controller) {
                      DrawerCubit.get(context).setMapController(controller,context); // احفظ الكنترولر وابدأ بجلب الموقع
                    },
                    // onTap: (LatLng latLng) {
                    //   DrawerCubit.get(context).selectedLocation = latLng;
                    //   DrawerCubit.get(context).emit(LocationUpdatedState()); // حدث الحالة لتظهر الـ Marker
                    // },
                    markers: DrawerCubit.get(context).selectedLocation == null
                        ? {}
                        : {
                      Marker(
                        markerId: MarkerId("selected-location"),
                        position: DrawerCubit.get(context).selectedLocation!,
                      )
                    },
                  ),

                      if (orientation == Orientation.landscape)

                        DraggableScrollableSheet(
                            initialChildSize: 0.2, // عند الفتح أول مرة
                            minChildSize: 0.2,
                            maxChildSize: 0.60, // عند السحب الكامل
                            builder: (context, scrollController) {
                              return  Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 10.r,
                                      offset: Offset(0, -5),
                                    ),
                                  ],
                                ),
                                child: SingleChildScrollView( //
                                  controller: scrollController,
                                  child: Padding(
                                    padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Center(
                                          child: Container(
                                            width: 50.w,
                                            height: 5.h,
                                            decoration: BoxDecoration(
                                              color: HexColor("#D8E3ED"),

                                              borderRadius: BorderRadius.circular(10.r),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                                          child: Form(
                                            key: formKey,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text("Address".tr, style: AppTextStyles.textFieldStyle),
                                                SizedBox(height: 16.h),
                                                defaultTextFieldLog(
                                                  controller: address,
                                                  enabled: false,
                                                  type: TextInputType.text,
                                                  hint: DrawerCubit.get(context).selectedLocation == null
                                                      ? "Locating...".tr
                                                      : "${DrawerCubit.get(context).selectedLocation!.latitude}, ${DrawerCubit.get(context).selectedLocation!.longitude}",

                                                  validate: (String? value) {
                                                    if (value!.isEmpty) {
                                                      return "address must not be empty".tr;
                                                    }
                                                    return null;
                                                  },
                                                ),
                                                SizedBox(height: 16.h),
                                                Text("Appartment".tr, style: AppTextStyles.textFieldStyle),
                                                SizedBox(height: 16.h),
                                                defaultTextFieldLog(
                                                  controller: appartment,
                                                  type: TextInputType.text,
                                                  hint: "dam".tr,
                                                  validate: (String? value) {
                                                    if (value!.isEmpty) {
                                                      return "Appartment must not be empty".tr;
                                                    }
                                                    return null;
                                                  },
                                                ),
                                                SizedBox(height: 16.h),
                                                Text("Label as".tr, style: AppTextStyles.textFieldStyle),
                                                SizedBox(height: 16.h),
                                                SizedBox(
                                                  height: 40.h,
                                                  child: ListView.separated(
                                                    scrollDirection: Axis.horizontal,
                                                    separatorBuilder: (context, index) => SizedBox(width: 8.w),
                                                    itemBuilder: (context, index) => GestureDetector(
                                                      onTap: () {
                                                        setState(() {
                                                          _selectedIndex = index;
                                                        });
                                                      },
                                                      child: _labelChip(typeKeys[index],context, isSelected: _selectedIndex == index),
                                                    ),
                                                    itemCount: typeKeys.length,
                                                  ),
                                                ),
                                                SizedBox(height: 24.h),
                                                Visibility(
                                                  visible: _selectedIndex==2,
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text("New Lable ".tr, style: AppTextStyles.textFieldStyle),
                                                      SizedBox(height: 16.h),
                                                      defaultTextFieldLog(
                                                        controller: other,
                                                        type: TextInputType.text,
                                                        hint: "lable".tr,
                                                        validate: (String? value) {
                                                          if (value!.isEmpty) {
                                                            return "Lable must not be empty".tr;
                                                          }
                                                          return null;
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(height: 24.h),
                                                button(onPressed: () {
                                                  if(formKey.currentState!.validate()){
                                                    DrawerCubit.get(context).postNewAddress(
                                                        lat: DrawerCubit.get(context).selectedLocation!.latitude,
                                                        lng:DrawerCubit.get(context). selectedLocation!.longitude,
                                                        appartment:appartment.text,
                                                        labelAs:typeKeys[_selectedIndex]
                                                    );}
                                                }, text: "Save location".tr),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                    ],

                  ),
                  leadingWidget: Padding(
                    padding: EdgeInsets.only(
                      bottom:orientation == Orientation.portrait? MediaQuery.of(context).padding.top+180.h:
                      MediaQuery.of(context).padding.top+300.h,

                    ),            child: Builder(

                      builder: (context) =>Directionality.of(context) == TextDirection.rtl?backIconsRight(onPressed: () {
                        Navigator.pop(context);
                      },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
                        Navigator.pop(context);

                      },):Text("")
                  ),
                  ),
                  visibleRight: false),

              body:orientation == Orientation.portrait?
              SingleChildScrollView( //
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
                      child: Form(
                        key: formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Address".tr, style: AppTextStyles.textFieldStyle),
                            SizedBox(height: 16.h),
                            defaultTextFieldLog(
                              controller: address,
                              enabled: false,
                              type: TextInputType.text,
                              hint: DrawerCubit.get(context).selectedLocation == null
                                  ? "Locating...".tr
                                  : "${DrawerCubit.get(context).selectedLocation!.latitude}, ${DrawerCubit.get(context).selectedLocation!.longitude}",
                              validate: (String? value) {

                              },
                            ),
                            SizedBox(height: 16.h),
                            Text("Appartment".tr, style: AppTextStyles.textFieldStyle),
                            SizedBox(height: 16.h),
                            defaultTextFieldLog(
                              controller: appartment,
                              type: TextInputType.text,
                              hint: "dam",
                              validate: (String? value) {
                                if (value!.isEmpty) {
                                  return "Appartment must not be empty".tr;
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16.h),
                            Text("Label as".tr, style: AppTextStyles.textFieldStyle),
                            SizedBox(height: 16.h),
                            SizedBox(
                              height: 40.h,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                separatorBuilder: (context, index) => SizedBox(width: 8.w),
                                itemBuilder: (context, index) => GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedIndex = index;
                                    });
                                  },
                                  child: _labelChip(typeLabel(typeKeys[index]),context, isSelected: _selectedIndex == index),
                                ),
                                itemCount: typeKeys.length,
                              ),
                            ),
                            SizedBox(height: 24.h),
                            Visibility(
                              visible: _selectedIndex==2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("New Lable ".tr, style: AppTextStyles.textFieldStyle),
                                  SizedBox(height: 16.h),
                                  defaultTextFieldLog(
                                    controller: other,
                                    type: TextInputType.text,
                                    hint: "lable",
                                    validate: (String? value) {
                                      if (value!.isEmpty) {
                                        return "Lable must not be empty".tr;
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 60.h),
                            button(onPressed: () {
    if(formKey.currentState!.validate()){
                              DrawerCubit.get(context).postNewAddress(
                                  lat: DrawerCubit.get(context).selectedLocation!.latitude,
                                  lng:DrawerCubit.get(context). selectedLocation!.longitude,
                                  appartment:appartment.text,
                                  labelAs: typeKeys[_selectedIndex]
                              );}
                            }, text: "Save location".tr),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ):SizedBox()

          ),
          if (state is AddAddressLoadStateStates)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor,),
              ),
            ),
          if (state is LocationLoadState)
            Container(
              color: Colors.black.withOpacity(0.3),
              child: Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor,),
              ),
            ),
        ],
      ),

    );
  }
}

Widget _labelChip(String label,context ,{bool isSelected = false}) {
  return Container(
    margin:  EdgeInsets.only(
      right: Directionality.of(context) == TextDirection.rtl ? 10.0.w : 0.0.w, // Arabic (RTL)
      left: Directionality.of(context) == TextDirection.ltr ? 10.0 .w: 0.0.w, // English (LTR)

    ),
    padding:  EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
    decoration: BoxDecoration(
      color: isSelected ? AppColor.primaryColor : Colors.white,
      borderRadius: BorderRadius.circular(20.r),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 8.r,
          offset: Offset(1, 1),
          spreadRadius: 1.r,
        ),
      ],
    ),
    child: Text(
      label,
      style: AppTextStyles.buttonTextStyle.copyWith(
        color: isSelected ? AppColor.backgroundColor : AppColor.textColor1,
        fontWeight: FontWeight.normal,
      ),
    ),
  );
}

