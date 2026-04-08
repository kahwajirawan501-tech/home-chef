import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:image_picker/image_picker.dart';

import '../../shared/styles/colors.dart';
import '../../shared/styles/styles.dart';
import '../../shared/components/components.dart';
import '../../shared/components/constant.dart';
import '../Model/MealModel.dart';
import '../item/component.dart';
import '../profile/cubit.dart';
import '../profile/state.dart';

class EditMealScreen extends StatefulWidget {
  final MealModel meal;
  const EditMealScreen({super.key, required this.meal});

  @override
  State<EditMealScreen> createState() => _EditMealScreenState();
}

class _EditMealScreenState extends State<EditMealScreen> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  final _ingredients = TextEditingController();
  final _details = TextEditingController();

  bool _pickUp = false;
  bool _delivery = false;
  bool _direct = false;

  // صور موجودة مسبقًا (مسارات من السيرفر) + إمكانية حذف أي واحدة
  late List<String> _existingPhotos;

  // صور جديدة يختارها المستخدم
  final List<File> _newPhotos = [];

  @override
  void initState() {
    super.initState();
    final m = widget.meal;
    _name.text = m.name;
    _price.text = m.price.toString();
    _ingredients.text = m.ingredients;
    _details.text = m.details;
    _pickUp = m.pickUp;
    _delivery = m.delivery;
    _direct = m.direct;
    _existingPhotos = List<String>.from(m.photos);
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _ingredients.dispose();
    _details.dispose();
    super.dispose();
  }

  String buildImageUrl(String base, String path) {
    final b = base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final p = path.startsWith('/') ? path.substring(1) : path;
    return '$b/$p';
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _newPhotos.add(File(picked.path)));
    }
  }

  Future<void> _save() async {
    if (_name.text.trim().isEmpty) {
      showToast(text: 'Please enter a name', state: ToastStates.WARNING);
      return;
    }
    final priceInt = int.tryParse(_price.text.trim());
    if (priceInt == null) {
      showToast(text: 'Price must be a number', state: ToastStates.WARNING);
      return;
    }

    final cubit = context.read<HomeChefProfileCubit>();

    // ارفع الصور الجديدة (إن وجدت)
    List<String> uploaded = [];
    if (_newPhotos.isNotEmpty) {
      // لو ما عندك uploadImages بهالكيوبيت، استدعِ من كيوبيت الإضافة أو انقل الدالة لهون
      uploaded = await cubit.uploadImages(_newPhotos); // أو استخدم AddItemCubit إذا معك هناك
      if (uploaded.isEmpty) {
        showToast(text: 'Image upload failed', state: ToastStates.EROOR);
        return;
      }
    }

    // الصور النهائية = الباقي من القديمة + الجديدة المرفوعة
    final photos = [..._existingPhotos, ...uploaded];

    final body = {
      'name': _name.text.trim(),
      'price': priceInt,
      'ingredients': _ingredients.text.trim(),
      'details': _details.text.trim(),
      'pickUp': _pickUp,
      'delivery': _delivery,
      'direct': _direct,
      'notdirect': !_direct,
      'photos': photos,
    };

    await cubit.updateMeal(mealId: widget.meal.id, body: body);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeChefProfileCubit, HomeChefProfileStates>(
      listener: (context, state) {
        if (state is HomeChefUpdateMealSuccessState &&
            state.mealId == widget.meal.id) {
          showToast(text: 'Meal updated successfully', state: ToastStates.SUCCESS);
          Navigator.pop(context, true); // رجّع true لو بدك تعيد تحميل القائمة
        }
        if (state is HomeChefUpdateMealErrorState &&
            state.mealId == widget.meal.id) {
          showToast(text: 'Failed: ${state.error}', state: ToastStates.EROOR);
        }
      },
      builder: (context, state) {
        final isSaving = state is HomeChefUpdateMealLoadingState &&
            state.mealId == widget.meal.id;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text('Edit Meal', style: AppTextStyles.titleTextStyle),
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            shadowColor: Colors.transparent,
            actions: [
              TextButton(
                onPressed: isSaving ? null : _save,
                child: isSaving
                    ? const SizedBox(
                  width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : Text('SAVE', style: TextStyle(color: AppColor.primaryColor)),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Name', style: AppTextStyles.textFieldStyle),
                SizedBox(height: 8.h),
                defaultTextFieldItem(
                  controller: _name,
                  type: TextInputType.name,
                  hint: 'Meal name',
                  color: HexColor('#FDFDFD'),
                ),

                SizedBox(height: 16.h),
                Text('Price', style: AppTextStyles.textFieldStyle),
                SizedBox(height: 8.h),
                defaultTextFieldItem(
                  controller: _price,
                  type: TextInputType.number,
                  hint: '\$50',
                  color: HexColor('#FDFDFD'),
                  width: 140.w,
                ),

                SizedBox(height: 16.h),
                Text('Photos', style: AppTextStyles.textFieldStyle),
                SizedBox(height: 8.h),

                // صور قديمة (مع حذف)
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: _existingPhotos.map((p) {
                    final url = buildImageUrl(api, p);
                    return Stack(
                      alignment: Alignment.topRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.network(
                            url,
                            width: 100.w,
                            height: 100.w,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              width: 100.w,
                              height: 100.w,
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          splashRadius: 16,
                          onPressed: () {
                            setState(() {
                              _existingPhotos.remove(p);
                            });
                          },
                        ),
                      ],
                    );
                  }).toList(),
                ),

                // صور جديدة (محلية) + إضافة
                SizedBox(height: 12.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: [
                    ..._newPhotos.map((f) => Stack(
                      alignment: Alignment.topRight,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.file(
                            f,
                            width: 100.w,
                            height: 100.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          splashRadius: 16,
                          onPressed: () {
                            setState(() {
                              _newPhotos.remove(f);
                            });
                          },
                        ),
                      ],
                    )),
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(color: Colors.grey.shade300),
                          color: Colors.white,
                        ),
                        child: const Icon(Icons.add_a_photo_outlined),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),
                Text('Ingredients', style: AppTextStyles.textFieldStyle),
                SizedBox(height: 8.h),
                defaultTextFieldItem(
                  controller: _ingredients,
                  height: 80,
                  type: TextInputType.multiline,
                  color: HexColor('#FDFDFD'),
                ),

                SizedBox(height: 16.h),
                Text('Details', style: AppTextStyles.textFieldStyle),
                SizedBox(height: 8.h),
                defaultTextFieldItem(
                  controller: _details,
                  height: 80,
                  type: TextInputType.multiline,
                  color: HexColor('#FDFDFD'),
                ),

                SizedBox(height: 16.h),
                Row(
                  children: [
                    customCheckbox(
                      value: _pickUp,
                      onChanged: (v) => setState(() => _pickUp = v ?? false),
                      label: "Pick Up",
                    ),
                    SizedBox(width: 16.w),
                    customCheckbox(
                      value: _delivery,
                      onChanged: (v) => setState(() => _delivery = v ?? false),
                      label: "Delivery",
                    ),
                    SizedBox(width: 16.w),
                    customCheckbox(
                      value: _direct,
                      onChanged: (v) => setState(() => _direct = v ?? false),
                      label: "Direct Sale",
                    ),
                  ],
                ),


                //
                // SizedBox(height: 24.h),
                // SizedBox(
                //   width: double.infinity,
                //   child: ElevatedButton(
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: AppColor.primaryColor,
                //       padding: EdgeInsets.symmetric(vertical: 14.h),
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(12.r),
                //       ),
                //     ),
                //     onPressed: isSaving ? null : _save,
                //     child: isSaving
                //         ? const SizedBox(
                //       width: 20, height: 20,
                //       child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                //     )
                //         : const Text('Save Changes'),
                //   ),
                // ),
              ],
            ),
          ),
        );
      },
    );
  }
}
