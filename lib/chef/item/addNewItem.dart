import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:home_chef/chef/item/state.dart';
import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/user_screen/component/appbar_component.dart';
import 'package:image_picker/image_picker.dart';
import '../../shared/components/components.dart';
import '../../shared/styles/styles.dart';
import 'component.dart';
import 'cubit.dart';

class AddNewItem extends StatefulWidget {
  final String categoryId;
  const AddNewItem({super.key, required this.categoryId});

  @override
  State<AddNewItem> createState() => _AddNewItemState();
}

class _AddNewItemState extends State<AddNewItem> {
  // Controllers كحقول
  final itemNameController = TextEditingController();
  final itemPriceController = TextEditingController();
  final itemIngredientsController = TextEditingController();
  final itemDetailsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // تصفير الحالة بعد أول frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = HomeChefAddItemCubit.get(context);
      cubit.resetForm(); // يمسح الصور والاختيارات
    });
  }

  @override
  void dispose() {
    itemNameController.dispose();
    itemPriceController.dispose();
    itemIngredientsController.dispose();
    itemDetailsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<HomeChefAddItemCubit, HomeChefAddItemStates>(
      listener: (context, state) {
        if (state is HomeChefAddItemSuccessState) {
          showToast(text: 'Meal Added Successfully', state: ToastStates.SUCCESS);
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        final cubit = HomeChefAddItemCubit.get(context);
        final images = cubit.images;
        Orientation orientation = MediaQuery.of(context).orientation;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar:appbar(
              orientation: orientation,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Add New Items",style: AppTextStyles.searchTextStyle,),

                ],
              ), context: context,
              leadingWidget: Builder(

                  builder: (context) =>
                  Directionality.of(context) == TextDirection.rtl?backIconsRight
                    (onPressed: () {
                    Navigator.pop(context);
                  },):Directionality.of(context) == TextDirection.ltr?backIconsLeft(onPressed: () {
Navigator.pop(context);


                  },):Text("")
              ),
              childActionsLeftPortrait:   defaultTextButton(
                function: () {
                  cubit.resetForm();
                  itemNameController.clear();
                  itemPriceController.clear();
                  itemIngredientsController.clear();
                  itemDetailsController.clear();
                },
                color: AppColor.primaryColor,
                text: 'RESET',
              ),
              childActionsRightPortrait:    defaultTextButton(
                function: () {
                  cubit.resetForm();
                  itemNameController.clear();
                  itemPriceController.clear();
                  itemIngredientsController.clear();
                  itemDetailsController.clear();
                },
                color: AppColor.primaryColor,
                text: 'RESET',
              ),
              visibleRight: true),
          // AppBar(
          //   surfaceTintColor: Colors.white,
          //   elevation: 0,
          //   shadowColor: Colors.transparent,
          //   backgroundColor: Colors.white,
          //   leading: Padding(
          //     padding: const EdgeInsets.only(left: 8.0),
          //     child: defaultIconButton(
          //       color: HexColor("ECF0F4"),
          //       function: () => Navigator.pop(context),
          //       icon: Icon(Icons.arrow_back_ios, color: AppColor.textColor1),
          //     ),
          //   ),
          //   title: Text("Add New Items", style: AppTextStyles.titleTextStyle),
          //   actions: [
          //     defaultTextButton(
          //       function: () {
          //         cubit.resetForm();
          //         itemNameController.clear();
          //         itemPriceController.clear();
          //         itemIngredientsController.clear();
          //         itemDetailsController.clear();
          //       },
          //       color: AppColor.primaryColor,
          //       text: 'RESET',
          //     ),
          //   ],
          // ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ITEM NAME", style: AppTextStyles.textFieldStyle),
                  const SizedBox(height: 16),
                  defaultTextFieldItem(
                    controller: itemNameController,
                    type: TextInputType.name,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter item name';
                      }
                      return null;
                    },
                    hint: 'Mazali Chicken Haleem',
                    color: HexColor("fdfdfd"),
                  ),

                  const SizedBox(height: 16),
                  Text("UPLOAD PHOTO", style: AppTextStyles.textFieldStyle),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 101,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length, // أو 5 لو ثابت
                      separatorBuilder: (context, index) => const SizedBox(width: 16),
                      itemBuilder: (context, index) {
                        final imgFile = images[index];
                        return GestureDetector(
                          onTap: () => _showImageSourceDialog(context, index),
                          child: DottedBorder(
                            color: HexColor("#E8EAED"),
                            strokeWidth: 2,
                            dashPattern: const [9, 3],
                            borderType: BorderType.RRect,
                            radius: const Radius.circular(16),
                            child: Container(
                              width: 111,
                              height: 101,
                              color: HexColor("FDFDFD"),
                              child: imgFile != null
                                  ? ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Image.file(
                                  imgFile,
                                  key: ValueKey(imgFile.path),
                                  fit: BoxFit.cover,
                                  width: 111,
                                  height: 101,
                                ),
                              )
                                  : Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/uploadImage.png",
                                      height: 50,
                                      alignment: Alignment.center,
                                    ),
                                    const SizedBox(height: 8),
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

                  const SizedBox(height: 16),
                  Text("PRICE", style: AppTextStyles.textFieldStyle),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      defaultTextFieldItem(
                        controller: itemPriceController,
                        type: TextInputType.number,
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
                      const SizedBox(width: 24),
                      customCheckbox(
                        value: cubit.isCheckedDelivery,
                        onChanged: (val) => cubit.toggleCheckboxDelivery(val!),
                        label: "Delivery",
                      ),

                      const SizedBox(width: 24),
                      customCheckbox(
                        value: cubit.isCheckedPickUp,
                        onChanged: (val) => cubit.toggleCheckboxPickUp(val!),
                        label: "PickUp",
                      ),

                    ],
                  ),

                  const SizedBox(height: 16),
                  Text("INGREDIENTS", style: AppTextStyles.textFieldStyle),
                  const SizedBox(height: 16),
                  defaultTextFieldItem(
                    height: 80,
                    controller: itemIngredientsController,
                    type: TextInputType.name,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter item ingredients';
                      }
                      return null;
                    },
                    hint:
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Bibendum in vel, mattis et amet dui mauris turpis.',
                    color: HexColor("#FDFDFD"),
                  ),

                  const SizedBox(height: 16),
                  Text("DETAILS", style: AppTextStyles.textFieldStyle),
                  const SizedBox(height: 16),
                  defaultTextFieldItem(
                    height: 80,
                    controller: itemDetailsController,
                    type: TextInputType.name,
                    validate: (value) {
                      if (value == null || value.isEmpty) {
                        return 'please enter item details';
                      }
                      return null;
                    },
                    hint:
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Bibendum in vel, mattis et amet dui mauris turpis.',
                    color: HexColor("#FDFDFD"),
                  ),

                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("IS IT AVAILABLE FOR DIRECT SALE?", style: AppTextStyles.textFieldStyle),
                      const SizedBox(width: 70),
                      Transform.scale(
                        scaleX: 0.9,
                        scaleY: 0.6,
                        child: Switch(
                          activeColor: AppColor.primaryColor,
                          activeTrackColor: AppColor.primaryColor.withOpacity(0.1),
                          inactiveTrackColor: HexColor("#FDFDFD"),
                          inactiveThumbColor: HexColor("#9C9BA6"),
                          trackOutlineColor: MaterialStateProperty.resolveWith<Color>(
                                (states) => states.contains(MaterialState.selected)
                                ? AppColor.primaryColor
                                : HexColor("#9C9BA6"),
                          ),
                          value: cubit.isDirectSale,
                          onChanged: cubit.toggleDirectSale,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                  button(
                    onPressed: () async {
                      final selectedImages = cubit.images.where((image) => image != null).cast<File>().toList();

                      if (selectedImages.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('يجب رفع صورة واحدة على الأقل')),
                        );
                        return;
                      }
                      if (selectedImages.length > 5) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('يمكنك رفع 5 صور كحد أقصى')),
                        );
                        return;
                      }
                      if (int.tryParse(itemPriceController.text.trim()) == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('يرجى إدخال السعر بشكل صحيح (أرقام فقط)')),
                        );
                        return;
                      }

                      // رفع الصور أولاً
                      final uploadedUrls = await cubit.uploadImages(selectedImages);
                      if (uploadedUrls.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('فشل رفع الصور')),
                        );
                        return;
                      }

                      final price = int.parse(itemPriceController.text.trim());

                      cubit.addMealToCategory(
                        categoryId: widget.categoryId,
                        name: itemNameController.text,
                        price: price,
                        ingredients: itemIngredientsController.text, // صح
                        details: itemDetailsController.text, // صح
                        pickUp: cubit.isCheckedPickUp,
                        delivery: cubit.isCheckedDelivery,
                        direct: cubit.isDirectSale,
                        notdirect: !cubit.isDirectSale,
                        photoPaths: uploadedUrls,
                      );
                    },
                    text: "Save Changes",
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Bottom sheet لاختيار المصدر
  void _showImageSourceDialog(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Captured from camera'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera, context, index);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text('Selection from the gallery'),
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

  Future<void> _pickImage(ImageSource source, BuildContext context, int index) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      HomeChefAddItemCubit.get(context).updateImage(index, file);
    }
  }
}
