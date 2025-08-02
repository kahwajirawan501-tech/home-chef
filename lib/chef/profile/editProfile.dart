import 'dart:io';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/profile/state.dart';
import 'package:image_picker/image_picker.dart';

import '../../shared/components/components.dart';
import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../user_screen/component/appbar_component.dart';
import '../Model/ChefModel.dart';
import 'cubit.dart';

class Editprofile extends StatefulWidget {
  final ChefModel chef;

  const Editprofile({super.key, required this.chef});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  late final TextEditingController bioController;
  late final TextEditingController chefNameController;

  @override
  void initState() {
    super.initState();
    final chef = widget.chef;
    bioController = TextEditingController(text: chef.description ?? '');
    //appartmentController = TextEditingController(text: chef.appartment ?? '');
    chefNameController = TextEditingController(text: chef.fullName ?? '');
  }

  Widget build(BuildContext context) {
    final cubit = HomeChefProfileCubit.get(context);
    final image = cubit.image;
    Orientation orientation = MediaQuery.of(context).orientation;
    return BlocConsumer<HomeChefProfileCubit, HomeChefProfileStates>(
      listener: (context, state) {
        if (state is HomeChefEditProfileSuccessState) {
          showToast(
            text: "\u062a\u0645 \u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0645\u0644\u0641 \u0627\u0644\u0634\u062e\u0635\u064a \u0628\u0646\u062c\u0627\u062d",
            state: ToastStates.SUCCESS,
          );
          Navigator.pop(context, true);
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: appbar(
            orientation: orientation,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('My Profile', style: AppTextStyles.searchTextStyle),
              ],
            ),
            context: context,
            leadingWidget: Builder(
              builder: (context) =>
              Directionality.of(context) == TextDirection.rtl
                  ? backIconsRight(onPressed: () => Navigator.pop(context))
                  : backIconsLeft(onPressed: () => Navigator.pop(context)),
            ),
            visibleRight: false,
          ),
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 16.h),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => _showImageSourceDialog(context),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CircleAvatar(
                              radius: 75.r,
                              backgroundImage: image != null
                                  ? FileImage(image)
                                  : (widget.chef.profileImage != null
                                  ? NetworkImage(
                                'http://192.168.1.103:3000${widget.chef.profileImage}',
                              )
                                  : AssetImage(
                                  'assets/images/default_profile.png')) as ImageProvider,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: HexColor('#ECF0F4'),
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                                child: IconButton(
                                  icon: Icon(Icons.edit, size: 18, color: HexColor('#523BB1')),
                                  onPressed: () => _showImageSourceDialog(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 32.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          defaultTextFieldItem(
                            controller: chefNameController,
                            type: TextInputType.name,
                            validate: (value) => value!.isEmpty ? 'Enter name' : null,
                            hint: 'Name',
                            color: HexColor("#fdfdfd"),
                            width: 150,
                            height: 42,
                          ),
                          SizedBox(height: 16.h),
                          Row(
                            children: [
                              Icon(Icons.star_border_outlined, size: 20.sp, color: AppColor.primaryColor),
                              SizedBox(width: 4.w),
                              Text("6.9", style: AppTextStyles.bodyTextStyle.copyWith(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 24.h),
                  Text("Bio", style: AppTextStyles.categoriesTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4.h),
                  defaultTextFieldItem(
                    controller: bioController,
                    type: TextInputType.name,
                    validate: (value) => value!.isEmpty ? 'Enter bio' : null,
                    hint: 'Bio',
                    color: HexColor("fdfdfd"),
                  ),
                  SizedBox(height: 24.h),
                  Text("Appartment", style: AppTextStyles.categoriesTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  SizedBox(height: 12.h),
                  // defaultTextFieldItem(
                  //   controller: appartmentController,
                  //   type: TextInputType.name,
                  //   validate: (value) => value!.isEmpty ? 'Enter apartment' : null,
                  //   hint: 'Apartment',
                  //   color: HexColor("fdfdfd"),
                  // ),
                  SizedBox(height: 100.h),
                  ConditionalBuilder(
                    condition: state is! HomeChefEditProfileLoadingState,
                    builder: (context) => button(
                      onPressed: () {
                        cubit.updateChefProfile(
                          fullName: chefNameController.text,
                          bio: bioController.text,
                        //  appartment: appartmentController.text,
                          addresses: [
                            {
                              "lat": 33.524115,
                              "lng": 36.357395,
                              "labelAs": "home",
                            }
                          ],
                          image: image, phoneNumber: '', addressId: '',
                        );
                      },
                      text: 'Save Changes',
                    ),
                    fallback: (context) => Center(child: CircularProgressIndicator()),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showImageSourceDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Captured from camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera, context);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo),
                title: Text('Selection from the gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery, context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source, BuildContext context) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      HomeChefProfileCubit.get(context).updateImage(file);
    }
  }
}
