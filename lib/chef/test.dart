// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hexcolor/hexcolor.dart';
// import 'package:home_chef/chef/profile/state.dart';
// import 'package:home_chef/shared/components/components.dart';
// import 'package:home_chef/shared/styles/colors.dart';
// import 'package:home_chef/shared/styles/styles.dart';
// import 'package:home_chef/user_screen/chef_view/foodModel.dart';
// import 'package:home_chef/user_screen/component/appbar_component.dart';
// import 'package:home_chef/user_screen/component/categories_component.dart';
// import 'package:home_chef/user_screen/component/popular_item_search_food_component.dart';
// import 'package:image_picker/image_picker.dart';
//
// import 'cubit.dart';
//
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   State<ProfileScreen> createState() => _FooddetailsState();
// }
//
// class _FooddetailsState extends State<ProfileScreen> {
//   int _selectedIndex = 0;
//   late String _selectedCategory;
//   List<Map<String, dynamic>> _selectedItems = [];
//
//   @override
//   void initState() {
//     super.initState();
//
//     if (food.isNotEmpty) {
//       _selectedCategory = food.keys.first;
//       _selectedItems = food[_selectedCategory] ?? [];
//     } else {
//       _selectedCategory = ""; // أو أي قيمة آمنة
//       _selectedItems = [];
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final cubit = HomeChefProfileCubit.get(context);
//     final image = cubit.image;
//
//     double screenWidth = MediaQuery.of(context).size.width;
//     Orientation orientation = MediaQuery.of(context).orientation;
//
//     return BlocConsumer<HomeChefProfileCubit, HomeChefProfileStates>(
//       listener: (context, state) {},
//       builder: (context, state) {
//         return Scaffold(
//           backgroundColor: AppColor.backgroundColor,
//           appBar: appbar(
//             orientation: orientation,
//             title: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text('My Profile', style: AppTextStyles.searchTextStyle),
//               ],
//             ),
//             context: context,
//             leadingWidget: Builder(
//               builder:
//                   (context) =>
//               Directionality.of(context) == TextDirection.rtl
//                   ? backIconsRight(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//               )
//                   : Directionality.of(context) == TextDirection.ltr
//                   ? backIconsLeft(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//               )
//                   : Text(""),
//             ),
//             visibleRight: false,
//           ),
//
//           body: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 16.h),
//             child: SingleChildScrollView(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (orientation == Orientation.portrait)
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 _showImageSourceDialog(context);
//                               },
//                               child: Stack(
//                                 alignment: Alignment.center,
//                                 children: [
//                                   Container(
//                                     width: 150.w,
//                                     height: 150.h,
//                                     decoration: BoxDecoration(
//                                       shape: BoxShape.circle,
//                                       color: HexColor('#ECF0F4'),
//                                       image:
//                                       image != null
//                                           ? DecorationImage(
//                                         image: FileImage(image),
//                                         fit: BoxFit.cover,
//                                       )
//                                           : null,
//                                     ),
//                                     child:
//                                     image == null
//                                         ? Center(
//                                       child: Image.asset(
//                                         "assets/images/uploadImage.png",
//                                         height: 50,
//                                       ),
//                                     )
//                                         : null,
//                                   ),
//
//                                   /// زر القلم
//                                   Positioned(
//                                     bottom: 0,
//                                     right: 0,
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         color: HexColor('#ECF0F4'),
//                                         border: Border.all(
//                                           color: Colors.white,
//                                           width: 2,
//                                         ),
//                                       ),
//                                       child: IconButton(
//                                         icon: Icon(
//                                           Icons.edit,
//                                           size: 18,
//                                           color: HexColor('#523BB1'),
//                                         ),
//                                         onPressed: () {
//                                           _showImageSourceDialog(
//                                             context,
//                                           ); // أو أي دالة تعديل أخرى
//                                         },
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//
//                             SizedBox(width: 32.w),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   " chef Name",
//                                   style: AppTextStyles.categoriesTextStyle
//                                       .copyWith(
//                                     color: AppColor.textColorSearch,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                                 SizedBox(height: 4.h),
//                                 Row(
//                                   children: [
//                                     Icon(
//                                       Icons.star_border_outlined,
//                                       size: 20.sp,
//                                       color: AppColor.primaryColor,
//                                     ),
//                                     SizedBox(width: 4.w),
//                                     Text(
//                                       "6.9",
//                                       style: AppTextStyles.bodyTextStyle
//                                           .copyWith(
//                                         fontWeight: FontWeight.bold,
//                                         color: AppColor.textColor1,
//                                       ),
//                                     ),
//
//                                     // استخدام "range" من الـ Map
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//
//                         SizedBox(height: 24.h),
//
//                         Row(
//                           children: [
//                             Icon(Icons.account_circle_outlined),
//                             SizedBox(width: 4.w),
//                             Text(
//                               "Bio",
//                               style: AppTextStyles.categoriesTextStyle.copyWith(
//                                 color: AppColor.textColorSearch,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 4.h),
//                         Text(
//                           "Prosciutto e funghi is a pizza variety .",
//                           style: AppTextStyles.buttonTextStyle.copyWith(
//                             color: AppColor.textColorCategories,
//                             fontWeight: FontWeight.normal,
//                           ),
//                         ),
//                         SizedBox(height: 24.h),
//                         Row(
//                           children: [
//                             Icon(Icons.home_outlined),
//                             SizedBox(width: 4.w),
//                             Text(
//                               "Adders",
//                               style: AppTextStyles.categoriesTextStyle.copyWith(
//                                 color: AppColor.textColorSearch,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 12.h),
//
//
//                         Text(
//                           "Prosciutto e funghi is a pizza variety .",
//                           style: AppTextStyles.buttonTextStyle.copyWith(
//                             color: AppColor.textColorCategories,
//                             fontWeight: FontWeight.normal,
//                           ),
//                         ),
//                       ],
//                     ),
//                   if (orientation == Orientation.landscape)
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: SizedBox(
//                             height: 200.h,
//                             width: double.infinity,
//                             child: ClipRRect(
//                               borderRadius: BorderRadius.all(
//                                 Radius.circular(25.r),
//                               ),
//                               child: Image(
//                                 image: AssetImage("assets/images/cheff.png"),
//                                 // صورة بديلة),
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 8.w),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Spicy chef",
//                                 style: AppTextStyles.categoriesTextStyle
//                                     .copyWith(
//                                   color: AppColor.textColorSearch,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               SizedBox(height: 4.h),
//                               Text(
//                                 "Maecenas sed diam eget risus varius blandit sit amet non magna."
//                                     " Integer posuere erat a ante venenatis dapibus posuere velit aliquet.",
//                                 style: AppTextStyles.buttonTextStyle.copyWith(
//                                   color: AppColor.textColorCategories,
//                                   fontWeight: FontWeight.normal,
//                                 ),
//                               ),
//                               SizedBox(height: 16.h),
//                               Row(
//                                 children: [
//                                   Icon(
//                                     Icons.star_border_outlined,
//                                     size: 20.spMin,
//                                     color: AppColor.primaryColor,
//                                   ),
//                                   SizedBox(width: 4.w),
//                                   Text(
//                                     "6.9",
//                                     style: AppTextStyles.bodyTextStyle.copyWith(
//                                       fontWeight: FontWeight.bold,
//                                       color: AppColor.textColor1,
//                                     ),
//                                   ),
//
//                                   // استخدام "range" من الـ Map
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(width: 4.h),
//                       ],
//                     ),
//                   SizedBox(height: 32.h),
//                   SizedBox(
//                     height: 40.h,
//
//                     child: ListView.separated(
//                       scrollDirection: Axis.horizontal,
//                       separatorBuilder:
//                           (context, index) => SizedBox(width: 8.w),
//                       itemBuilder:
//                           (context, index) => GestureDetector(
//                         onTap: () {
//                           setState(() {
//                             _selectedIndex = index;
//                             _selectedCategory = food.keys.toList()[index];
//                             _selectedItems = food[_selectedCategory] ?? [];
//                           });
//                         },
//                         child: category(
//                           label: food.keys.toList()[index],
//                           context: context,
//                           isSelected: _selectedIndex == index,
//                           border: Border.all(
//                             width: 0.5.w,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//                       itemCount: food.length,
//                     ),
//                   ),
//                   SizedBox(height: 16.h),
//                   _selectedItems.isEmpty
//                       ? Text("")
//                       : Text(
//                     "$_selectedCategory (" +
//                         "${_selectedItems.length}" +
//                         ")",
//                     style: AppTextStyles.categoriesTextStyle.copyWith(
//                       color: AppColor.textColorSearch,
//                     ),
//                   ),
//
//                   SizedBox(height: 16.h),
//                   _selectedItems.isEmpty
//                       ? Center(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           Icons.fastfood_outlined,
//                           size: 64.sp,
//                           color: Colors.grey,
//                         ),
//                         SizedBox(height: 10.h),
//                         Text(
//                           "No food items found",
//                           style: TextStyle(color: Colors.grey),
//                         ),
//                       ],
//                     ),
//                   )
//                   // رسالة بديلة
//                       : orientation == Orientation.portrait
//                       ? GridView.builder(
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: screenWidth > 600.w ? 4 : 2,
//                       // إذا الشاشة واسعة يظهر 3 أعمدة
//                       mainAxisSpacing: 16.h,
//                       crossAxisSpacing: 16.w,
//                       childAspectRatio: screenWidth > 600.w ? 0.9 : 0.9,
//                     ),
//                     itemCount: _selectedItems.length,
//                     itemBuilder:
//                         (context, index) => popularItemSearchFood(
//                       food: _selectedItems[index],
//                       context: context,
//                       orientation: orientation,
//                     ),
//                   )
//                       : GridView.builder(
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 1, // إذا الشاشة واسعة يظهر 3 أعمدة
//                       mainAxisSpacing: 8.h,
//                       crossAxisSpacing: 32.w,
//                     ),
//                     itemCount: _selectedItems.length,
//                     itemBuilder:
//                         (context, index) => popularItemSearchFood(
//                       food: _selectedItems[index],
//                       context: context,
//                       orientation: orientation,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   //الدالة يلي وقت اضغط على الايقونة
//   void _showImageSourceDialog(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) {
//         return SafeArea(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               ListTile(
//                 leading: Icon(Icons.camera_alt),
//                 title: Text('Captured from camera'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickImage(ImageSource.camera, context);
//                 },
//               ),
//               ListTile(
//                 leading: Icon(Icons.photo),
//                 title: Text('Selection from the gallery'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickImage(ImageSource.gallery, context);
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//   Future<void> _pickImage(ImageSource source, BuildContext context) async {
//     final picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: source);
//
//     if (pickedFile != null) {
//       final file = File(pickedFile.path);
//       HomeChefProfileCubit.get(context).updateImage(file);
//     }
//   }
// }
