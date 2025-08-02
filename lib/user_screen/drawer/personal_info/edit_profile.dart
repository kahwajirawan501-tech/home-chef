import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/components/constant.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/splash_screen/cubit/cubit.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:home_chef/user_screen/drawer/cubit/cubit.dart';
import 'package:home_chef/user_screen/drawer/cubit/states.dart';
import 'package:image_picker/image_picker.dart';

class EditeProfile extends StatefulWidget {
  const EditeProfile({super.key});

  @override
  State<EditeProfile> createState() => _EditeProfileState();
}

class _EditeProfileState extends State<EditeProfile> {
  var fullName=TextEditingController();

  var number=TextEditingController();

  var bio=TextEditingController();

  File? image;
  String? imageFile;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration.zero, () {
      setState(() {
        fullName.text = CacheHelper.getData(key: "fullName") ?? "";
        number.text=phoneNumberUser??"";
        bio.text=bioUser??"";
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return BlocConsumer<DrawerCubit,DrawerStates>(
      listener: (context, state) {
        if(state is PostFileSucssessfullStateStates){
          DrawerCubit.get(context).putToUpdateInformationProfile(
            profileImage: DrawerCubit.get(context).image,
             fullName: fullName.text,
            phoneNumber: number.text,
            description: bio.text,
              role: CacheHelper.getData(key: "role")
          );
        }
        else if(state is PostFileErrorStateStates){
          showToast(text: "${"error when image upload".tr}${state.message}", state: ToastStates.EROOR);

        }
        if(state is PutUpdateProfileSuccessState){
          showToast(text:"Personal information has been updated successfully.".tr, state: ToastStates.SUCCESS);
          SplashCubit.get(context).getInformationUserById(idChef:CacheHelper.getData(key: "id"), role: CacheHelper.getData(key: "role"));


          Navigator.pop(context);


        }
        else if(state is PutUpdateProfileErrorState){
          showToast(text:"${"Personal information was not updated successfully.".tr}${state.error}", state: ToastStates.EROOR);

        }
      },
      builder: (context, state) => Stack(
        children: [
          Scaffold(
            backgroundColor: AppColor.backgroundColor,
            appBar:
            appbar(
                orientation: orientation,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Edit Profile".tr,style: AppTextStyles.searchTextStyle,),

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
              padding:  EdgeInsets.symmetric(horizontal: 24.0.w,vertical:16.h ),
              child: SingleChildScrollView(

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment(1, 1),
                            children: [
                              CircleAvatar(
                                radius: 50.r,
                                backgroundImage: image != null
                                    ? FileImage(image!) as ImageProvider
                                    :imageProfile!=null?NetworkImage(api+imageProfile!) :AssetImage(imageCopy),
                              ),
                              GestureDetector(
                                  onTap: () {
                                    bottomSheet(context);
                                  },
                                  child: Image(image:AssetImage("assets/images/edit_icon.png"),width: 30.w,height: 30.h,))

                            ],
                          ),
                        ]
                    ),
                    SizedBox(height: 24.h),
                    Text(
                        "FullName".tr,
                        style:AppTextStyles.textFieldStyle ),
                    SizedBox(height: 16.h,),
                    defaultTextFieldLog(
                      controller: fullName,
                      type: TextInputType.text,
                      hint: "Vishal Khadok",
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "name must not be empty".tr;
                        }

                        return null;
                      },
                    ),

                    SizedBox(height: 16.h,),

                    Text(
                        "Phone Number".tr,
                        style:AppTextStyles.textFieldStyle ),
                    SizedBox(height: 16.h,),
                    defaultTextFieldLog(
                      controller: number,
                      type: TextInputType.number,
                      hint: "0-981-538-189",
                      validate: (String? value) {
                        if (value!.isEmpty) {
                          return "number must not be empty".tr;
                        }

                        return null;
                      },
                    ),
                    SizedBox(height: 16.h,),
                    Visibility(
                      visible: CacheHelper.getData(key: "role")=="user" ,
                      child: Text(
                          "Bio".tr,

                          style:AppTextStyles.textFieldStyle ),
                    ),
                    Visibility(
                        visible: CacheHelper.getData(key: "role")=="user" ,

                        child: SizedBox(height: 16.h,)),
                    Visibility(
                      visible: CacheHelper.getData(key: "role")=="user" ,

                      child: defaultTextFieldLog(
                        controller: bio,
                        type: TextInputType.text,
                        hint: "I love ...".tr,
                        validate: (String? value) {
                          if (value!.isEmpty) {
                            return "Bio must not be empty".tr;
                          }

                          return null;
                        },
                      ),
                    ),


                  ],

                ),
              ),
            ),
            bottomNavigationBar:  Padding(
              padding: const EdgeInsets.all(16.0),
              child:button(onPressed: () {
                if(image!=null) {
                  DrawerCubit.get(context).postImageAsFile(image!);
                }

                else{
                  DrawerCubit.get(context).putToUpdateInformationProfile(
                      fullName: fullName.text,
                      description: bio.text,
                      phoneNumber:number.text,
                      role: CacheHelper.getData(key: "role")
                  );

                }

              }, text: "Save".tr),
            ),
          ),
          if (state is PostFileLoadStateStates||state is PutUpdateProfileLoadingState)
            Container(
              color: Colors.black.withOpacity(0.2),
              child: Center(
                child: CircularProgressIndicator(color: AppColor.primaryColor,),
              ),
            ),
        ],
      ),
    );
  }

  void bottomSheet(context) {
    return  showCustomModal(

      context,
      title:"Change image".tr,
      description:" choose the picture from the Gallery or Camera ?".tr,
      titleButton1: "From Gallery".tr,
      titleButton2: "From Camera".tr,
      onPressed1: () {
        _getFromGallery();
        Navigator.pop(context);
      },
      onPressed2: () {
        _getFromCamera();
        Navigator.pop(context);
      },);
  }

  _getFromGallery() async {
    var picker=ImagePicker();
    // PickedFile?image;
    final pickFile=await picker.pickImage(source: ImageSource.gallery);

    if (pickFile!=null) {
      setState(() {
        imageFile = pickFile.path;
        image=File(pickFile.path);
      //  imageFiles=image;
        print(image);

      });
      // bytes=File(image!.path).readAsBytesSync();
      // img64=base64Encode(bytes!);

    }

  }

  /// Get from Camera
  _getFromCamera() async {
    var picker=ImagePicker();
    // PickedFile?image;
    final pickFile=await picker.pickImage(source: ImageSource.camera);

    if (pickFile!=null) {
      setState(() {
        imageFile = pickFile.path;
        image=File(pickFile.path);
       // imageFiles=image;
        print(image);

      });
      // bytes=File(image!.path).readAsBytesSync();
      // img64=base64Encode(bytes!);
    }
  }
}
// DrawerCubit.get(context).getInformationUserByIdDrawer(idChef: idUser.toString(), role: roleUser.toString());
// if (roleUser == "chef") {
//   nameUser = DrawerCubit.get(context).chefModel!.fullName ?? '';
//   imageProfile=DrawerCubit.get(context).chefModel!.profileImage??'';
//   phoneNumberUser=DrawerCubit.get(context).chefModel!.phoneNumber??'';
//   bioUser=DrawerCubit.get(context).chefModel!.description??'';
// } else if (roleUser == "user") {
//   nameUser = DrawerCubit.get(context).userModel!.fullName ?? '';
//   imageProfile=DrawerCubit.get(context).userModel!.profileImage??'';
//   phoneNumberUser=DrawerCubit.get(context).userModel!.phoneNumber??'';
//   bioUser=DrawerCubit.get(context).userModel!.description??'';
// } else if (roleUser == "delivery") {
//   nameUser = DrawerCubit.get(context).deliveryModel!.fullName ?? '';
//   // imageProfile=DrawerCubit.get(context).deliveryModel!.??'';
//   // phoneNumberUser=DrawerCubit.get(context).deliveryModel!.phoneNumber??'';
//   bioUser=DrawerCubit.get(context).chefModel!.description??'';
// }