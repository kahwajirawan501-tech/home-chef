import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hexcolor/hexcolor.dart';

import 'package:home_chef/shared/styles/colors.dart';
import 'package:home_chef/shared/styles/styles.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';

import 'package:home_chef/chef/Model/CategoriesModel.dart';
import 'package:home_chef/user_screen/drawer/categories/cubit.dart';
import 'package:home_chef/user_screen/drawer/categories/state.dart';

class CategoryManagerScreen extends StatefulWidget {
  const CategoryManagerScreen({super.key});

  @override
  State<CategoryManagerScreen> createState() => _CategoryManagerScreenState();
}

class _CategoryManagerScreenState extends State<CategoryManagerScreen> {
  String _query = '';

  @override
  void initState() {
    super.initState();
    // حضّر البيانات أول ما تفتح الشاشة
    Future.microtask(() async {
      final cubit = CategoryCubit.of(context);
      await cubit.loadAllCategories();
      final profileCats = (CacheHelper.getData(key: 'categories') ?? []) as List;
      cubit.initSelectedFromProfile(List<String>.from(profileCats));

    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryCubit, categoryStates>(
      listener: (context, state) {
        if (state is HomeChefUpdateCategoriesSaved) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم حفظ التصنيفات بنجاح')),
          );
          Navigator.pop(context);
        }
        if (state is HomeChefUpdateCategoriesError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('فشل الحفظ: ${state.error}')),
          );
        }
      },

      builder: (context, state) {
        final cubit = CategoryCubit.of(context);
        final bool loading = state is HomeChefUpdateCategoriesLoading;

        // تصفية حسب البحث
        final List<CategoryModel> filtered = cubit.allCategories.where((c) {
          if (_query.trim().isEmpty) return true;
          return c.name.toLowerCase().contains(_query.toLowerCase());
        }).toList();

        return Scaffold(
          backgroundColor: AppColor.backgroundColor,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: Text('Manage Categories', style: AppTextStyles.titleTextStyle),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              color: AppColor.textColor1,
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Column(
            children: [
              // شريط بحث بسيط
              Padding(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
                child: TextField(
                  onChanged: (v) => setState(() => _query = v),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن تصنيف…',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: HexColor("#E8EAED")),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: HexColor("#E8EAED")),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
                  ),
                ),
              ),

              // القائمة
              Expanded(
                child: loading && cubit.allCategories.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    final cat = filtered[index];
                    final selected = cubit.selectedCategoryIds.contains(cat.id);
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected ? AppColor.primaryColor : HexColor("#E8EAED"),
                          width: 1,
                        ),
                      ),
                      child: CheckboxListTile(
                        value: selected,
                        onChanged: (_) => cubit.toggleCategory(cat.id),
                        title: Text(
                          cat.name,
                          style: AppTextStyles.bodyTextStyle.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColor.textColorSearch,
                          ),
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: AppColor.primaryColor,
                        checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                      ),
                    );
                  },
                ),
              ),

              // شريط سفلي للحفظ
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: loading ? null : () => cubit.saveSelectedCategories(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: loading
                          ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                          : const Text('Save',style: TextStyle(color: Colors.white),),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
