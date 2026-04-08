import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Model/CategoriesModel.dart';
import 'package:home_chef/user_screen/drawer/categories/state.dart';

import '../../../shared/network/local/cache_helper.dart';
import '../../../shared/network/remote/dio_helper.dart';

class CategoryCubit extends Cubit<categoryStates> {
  CategoryCubit() : super(HomeChefUpdateCategoriesInitial());

  static CategoryCubit of(context) => BlocProvider.of<CategoryCubit>(context);

  List<CategoryModel> allCategories = [];
  final Set<String> selectedCategoryIds = {};

  void initSelectedFromProfile(List<String> profileCategoryIds) {
    selectedCategoryIds
      ..clear()
      ..addAll(profileCategoryIds);
    emit(HomeChefUpdateCategoriesRefreshed()); // تحديث واجهة فقط
  }

  void toggleCategory(String id) {
    if (selectedCategoryIds.contains(id)) {
      selectedCategoryIds.remove(id);
    } else {
      selectedCategoryIds.add(id);
    }
    emit(HomeChefUpdateCategoriesRefreshed()); // تحديث واجهة فقط
  }

  Future<void> loadAllCategories() async {
    emit(HomeChefUpdateCategoriesLoading());
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final res = await DioHelper.getData(
        url: 'categories',
        token: token,
      );
      allCategories =
          (res.data as List).map((e) => CategoryModel.fromJson(e)).toList();

      emit(HomeChefUpdateCategoriesRefreshed()); // تحديث واجهة فقط
    } catch (e) {
      emit(HomeChefUpdateCategoriesError(e.toString()));
    }
  }

  Future<void> saveSelectedCategories() async {
    emit(HomeChefUpdateCategoriesLoading());
    try {
      final token = CacheHelper.getData(key: 'accessToken');

      // 1) جبنا بروفايل الشيف الحالي
      final chefId = CacheHelper.getData(key: 'id') ?? CacheHelper.getData(key: 'chefId');
      final profileRes = await DioHelper.getData(
        url: 'user/$chefId',
        token: token,
      );
      final p = profileRes.data; // JSON

      // 2) بنينا بايـلود كامل مع نفس القيم + التصنيفات الجديدة
      final body = {
        "fullName": p["fullName"],
        "description": p["description"],
        "phoneNumber": p["phoneNumber"],
        "profileImage": p["profileImage"],              // string مسار الصورة
        "addressId": (p["addresses"] is List && p["addresses"].isNotEmpty)
            ? p["addresses"][0]["_id"]                  // خذ أول عنوان
            : p["addressId"],                            // أو addressId مباشر إن موجود
        "categories": selectedCategoryIds.toList(),
        "depositThreshold": p["depositThreshold"] ?? 0,
        "available": p["available"] ?? true,
        // لو السيرفر عنده فالدشن على depositReceivers أو غيره:
        // "depositReceivers": p["depositReceivers"] ?? [],
      };

      // 3) أرسل JSON (مش FormData) — حسب ما اشتغل معك بالـ Postman
      final res = await DioHelper.putData(
        url: 'user/chef',
        data: body,
        token: token,
      );

      emit(HomeChefUpdateCategoriesSaved());
    } catch (e) {
      // لو بدك تشوف رد السيرفر النصّي:
      // if (e is DioError) print(e.response?.data);
      emit(HomeChefUpdateCategoriesError(e.toString()));
    }
  }

}
