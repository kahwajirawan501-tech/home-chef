import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/item/state.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:image_picker/image_picker.dart';
import '../../shared/components/components.dart';
import '../../shared/styles/styles.dart';
import 'cubit.dart';

class AddNewItem extends StatelessWidget {
  final String categoryId;

  AddNewItem({required this.categoryId});

  @override
  Widget build(BuildContext context) {
    var itemNameController = TextEditingController();
    var itemPriceController = TextEditingController();
    var itemIngridentsController = TextEditingController();
    var itemDetailsController = TextEditingController();
    final cubit = HomeChefAddItemCubit.get(context);
    final images = cubit.images;
    return BlocConsumer<HomeChefAddItemCubit, HomeChefAddItemStates>(
      listener: (context, state) {
        if (state is HomeChefAddItemSuccessState) {
          Navigator.pop(context); // يرجع للشاشة السابقة
          showToast(
            text: 'Meal Added Successfully',
            state: ToastStates.SUCCESS,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,

          appBar: AppBar(
            surfaceTintColor: Colors.white,

            // هذا مهم من Flutter 3.10 وما فوق
            elevation: 0,
            // تمنع ظهور الظل
            shadowColor: Colors.transparent,
            backgroundColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: defaultIconButton(
                color: HexColor("ECF0F4"),
                function: () {},
                icon: Icon(Icons.arrow_back_ios, color: AppColor.textColor1),
              ),
            ),
            title: Text("Add New Items", style: AppTextStyles.titleTextStyle),
            actions: [
              defaultTextButton(
                function: () {},
                color: AppColor.primaryColor,
                text: 'reset'.toUpperCase(),
              ),
            ],
          ),
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "item name".toUpperCase(),
                    style: AppTextStyles.textFieldStyle,
                  ),
                  SizedBox(height: 16),
                  defaultTextFieldItem(
                    controller: itemNameController,
                    type: TextInputType.name,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter item name';
                      }
                      return null;
                    },

                    hint: 'Mazalichiken Halim',
                    color: HexColor("fdfdfd"),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Upload photo".toUpperCase(),
                    style: AppTextStyles.textFieldStyle,
                  ),
                  SizedBox(height: 16),
                  SizedBox(
                    height: 101,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      separatorBuilder: (context, index) => SizedBox(width: 16),
                      // المسافة بين العناصر
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            _showImageSourceDialog(context, index);
                          },
                          child: DottedBorder(
                            color: HexColor("#E8EAED"),
                            strokeWidth: 2,
                            dashPattern: [9, 3],
                            borderType: BorderType.RRect,
                            radius: Radius.circular(16),
                            child: Container(
                              width: 111,
                              height: 101,
                              color: HexColor("FDFDFD"),
                              child:
                                  images[index] != null
                                      ? ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: Image.file(
                                          images[index]!,
                                          fit: BoxFit.cover,
                                          width: 111,
                                          height: 101,
                                        ),
                                      )
                                      : Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/images/uploadImage.png",
                                              height: 50,
                                              alignment: Alignment.center,
                                            ),
                                            SizedBox(height: 8),
                                            Text(
                                              "Add",
                                              style: TextStyle(
                                                color: HexColor("#9C9BA6"),
                                                fontSize: 13,
                                                fontFamily: 'Sen',
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 16),
                  Text(
                    "price".toUpperCase(),
                    style: AppTextStyles.textFieldStyle,
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      defaultTextFieldItem(
                        controller: itemPriceController,
                        type: TextInputType.number,
                        // 🔺 تم التعديل هنا
                        validate: (value) {
                          if (value == null || value.isEmpty) {
                            return 'please enter item price';
                          }
                          if (int.tryParse(value.trim()) == null) {
                            return 'price must be a number';
                          }
                          return null;
                        },
                        hint: '\$50',
                        color: HexColor("#fdfdfd"),
                        width: 115,
                        height: 42,
                      ),

                      SizedBox(width: 24),
                      Row(
                        children: [
                          Checkbox(
                            fillColor: MaterialStateProperty.resolveWith<
                              Color?
                            >((Set<MaterialState> states) {
                              return HexColor("#FDFDFD"); // اللون بدون تحديد
                            }),
                            activeColor: Colors.white,
                            // داخل المربع عند التحديد
                            checkColor: AppColor.primaryColor,
                            // لون علامة الصح
                            side: MaterialStateBorderSide.resolveWith((
                              Set<MaterialState> states,
                            ) {
                              if (states.contains(MaterialState.selected)) {
                                return BorderSide(
                                  color: AppColor.primaryColor,
                                  width: 1,
                                ); // عند التحديد
                              }
                              return BorderSide(
                                color: HexColor("#E8EAED"),
                                width: 1,
                              ); // بدون تحديد
                            }),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),

                            value: cubit.isCheckedPickUp,
                            onChanged: (value) {
                              cubit.toggleCheckboxPickUp(value!);
                            },
                          ),
                          Text(
                            "Pick Up",
                            style: TextStyle(
                              fontSize: 13,
                              color: HexColor("#9C9BA6"), // لون النص
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 24),
                      Row(
                        children: [
                          Checkbox(
                            fillColor: MaterialStateProperty.resolveWith<
                              Color?
                            >((Set<MaterialState> states) {
                              return HexColor("#FDFDFD"); // اللون بدون تحديد
                            }),
                            activeColor: Colors.white,
                            // داخل المربع عند التحديد
                            checkColor: AppColor.primaryColor,
                            // لون علامة الصح
                            side: MaterialStateBorderSide.resolveWith((
                              Set<MaterialState> states,
                            ) {
                              if (states.contains(MaterialState.selected)) {
                                return BorderSide(
                                  color: AppColor.primaryColor,
                                  width: 1,
                                ); // عند التحديد
                              }
                              return BorderSide(
                                color: HexColor("#E8EAED"),
                                width: 1,
                              ); // بدون تحديد
                            }),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),

                            value: cubit.isCheckedDelivery,
                            onChanged: (value) {
                              cubit.toggleCheckboxDelivery(value!);
                            },
                          ),
                          Text(
                            "Delivery",
                            style: TextStyle(
                              fontSize: 13,
                              color: HexColor("#9C9BA6"), // لون النص
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 16),
                  Text(
                    "ingridents ".toUpperCase(),
                    style: AppTextStyles.textFieldStyle,
                  ),
                  SizedBox(height: 16),
                  defaultTextFieldItem(
                    height: 80,
                    //  hightt: 290,
                    controller: itemIngridentsController,
                    type: TextInputType.name,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter item Ingridents';
                      }
                      return null;
                    },

                    hint:
                        'Lorem ipsum dolor sit amet, consectetur adips cing elit. Bibendum in vel, mattis et amet dui mauris turpis.',
                    color: HexColor("#FDFDFD"),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Details".toUpperCase(),
                    style: AppTextStyles.textFieldStyle,
                  ),
                  SizedBox(height: 16),
                  defaultTextFieldItem(
                    height: 80,
                    //  hightt: 290,
                    controller: itemDetailsController,
                    type: TextInputType.name,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter item Details';
                      }
                      return null;
                    },

                    hint:
                        'Lorem ipsum dolor sit amet, consectetur adips cing elit. Bibendum in vel, mattis et amet dui mauris turpis.',
                    color: HexColor("#FDFDFD"),
                  ),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "Is it available for direct sale? ".toUpperCase(),
                        style: AppTextStyles.textFieldStyle,
                      ),
                      SizedBox(width: 70),
                      Transform.scale(
                        //scale: 0.7,
                        scaleX: 0.9,
                        scaleY: 0.6,
                        child: Switch(
                          activeColor: AppColor.primaryColor,
                          activeTrackColor: AppColor.primaryColor.withOpacity(
                            0.1,
                          ),
                          inactiveTrackColor: HexColor("#FDFDFD"),
                          inactiveThumbColor: HexColor("#9C9BA6"),
                          trackOutlineColor:
                              MaterialStateProperty.resolveWith<Color>((
                                states,
                              ) {
                                if (states.contains(MaterialState.selected)) {
                                  return AppColor
                                      .primaryColor; // لون الحواف عند التفعيل
                                } else {
                                  return HexColor(
                                    "#9C9BA6",
                                  ); // لون الحواف عند التعطيل
                                }
                              }),
                          value: cubit.isDirectSale,
                          onChanged: (value) {
                            cubit.toggleDirectSale(value);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),button(
                    onPressed: () async {
                      final selectedImages = cubit.images
                          .where((image) => image != null)
                          .cast<File>()
                          .toList();

                      if (selectedImages.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('يجب رفع صورة واحدة على الأقل'),
                          ),
                        );
                        return;
                      }

                      if (selectedImages.length > 5) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('يمكنك رفع 5 صور كحد أقصى')),
                        );
                        return;
                      }

                      if (int.tryParse(itemPriceController.text.trim()) == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'يرجى إدخال السعر بشكل صحيح (أرقام فقط)',
                            ),
                          ),
                        );
                        return;
                      }

                      // ✅ رفع الصور أولاً
                      final uploadedUrls = await cubit.uploadImages(selectedImages);

                      if (uploadedUrls.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('فشل رفع الصور')),
                        );
                        return;
                      }

                      final price = int.parse(itemPriceController.text.trim());

                      // ✅ تمرير روابط الصور بدلاً من المسارات المحلية
                      cubit.addMealToCategory(
                        categoryId: categoryId,
                        name: itemNameController.text,
                        price: price,
                        ingredients: itemDetailsController.text,
                        details: itemIngridentsController.text,
                        pickUp: cubit.isCheckedPickUp,
                        delivery: cubit.isCheckedDelivery,
                        direct: cubit.isDirectSale,
                        notdirect: !cubit.isDirectSale,
                        photoPaths: uploadedUrls,
                      );
                    },
                    text: "Save Changes",
                  )

                ],
              ),
            ),
          ),
        );
      },
    );
  }

  //الدالة يلي وقت اضغط على الايقونة
  void _showImageSourceDialog(BuildContext context, int index) {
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
                  _pickImage(ImageSource.camera, context, index);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo),
                title: Text('Selection from the gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery, context, index);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(
    ImageSource source,
    BuildContext context,
    int index,
  ) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      HomeChefAddItemCubit.get(context).updateImage(index, file);
    }
  }
}
