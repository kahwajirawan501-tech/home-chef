import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:home_chef/shared/components/components.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:image_picker/image_picker.dart';

class EditeProfile extends StatefulWidget {
  const EditeProfile({super.key});

  @override
  State<EditeProfile> createState() => _EditeProfileState();
}

class _EditeProfileState extends State<EditeProfile> {
  var fullName=TextEditingController();

  var emailAddress=TextEditingController();

  var number=TextEditingController();

  var bio=TextEditingController();

  File? image;
  String? imageFile;
  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar:
      appbar(
          orientation: orientation,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Edit Profile',style: AppTextStyles.searchTextStyle,),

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
                            : AssetImage('assets/images/Image.png'),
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
                  "fullName",
                  style:AppTextStyles.textFieldStyle ),
              SizedBox(height: 16.h,),
              defaultTextFieldLog(
                controller: fullName,
                type: TextInputType.text,
                hint: "Vishal Khadok",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "name must not be empty";
                  }

                  return null;
                },
              ),
              SizedBox(height: 16.h,),
              Text(
                  "Email",
                  style:AppTextStyles.textFieldStyle ),
              SizedBox(height: 16.h,),
              defaultTextFieldLog(
                controller: emailAddress,
                type: TextInputType.emailAddress,
                hint: "example@gmail.com",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "email must not be empty";
                  }
                  if (!value.endsWith('@gmail.com')) {
                    return "email must end with @gmail.com";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h,),

              Text(
                  "Phone Number",
                  style:AppTextStyles.textFieldStyle ),
              SizedBox(height: 16.h,),
              defaultTextFieldLog(
                controller: number,
                type: TextInputType.number,
                hint: "408-841-0926",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "number must not be empty";
                  }
                  if (!value.endsWith('@gmail.com')) {
                    return "number must end with @gmail.com";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.h,),
              Text(
                  "Bio",

                  style:AppTextStyles.textFieldStyle ),
              SizedBox(height: 16.h,),
              defaultTextFieldLog(
                controller: bio,
                type: TextInputType.text,
                hint: "I love fast food",
                validate: (String? value) {
                  if (value!.isEmpty) {
                    return "Bio must not be empty";
                  }
                  if (!value.endsWith('@gmail.com')) {
                    return "Bio must end with @gmail.com";
                  }
                  return null;
                },
              ),
              SizedBox(height: 60.h,),
              button(onPressed: () {

              }, text: "Save"),
              SizedBox(height: 16.h,),

            ],

          ),
        ),
      ),
    );
  }

  void bottomSheet(context) {
    return  showCustomModal(

      context,
      title:"Change image",
      description:" choose the picture from the Gallery or Camera ?",
      titleButton1: "From Gallery",
      titleButton2: "From Camera",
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
