abstract class categoryStates {}

class HomeChefUpdateCategoriesInitial extends categoryStates {}

class HomeChefUpdateCategoriesLoading extends categoryStates {}

/// تحديث واجهة فقط (مثل اختيار/إلغاء اختيار كاتيجوري أو تحميل القائمة)
class HomeChefUpdateCategoriesRefreshed extends categoryStates {}

/// نجاح الحفظ فعليًا على السيرفر
class HomeChefUpdateCategoriesSaved extends categoryStates {}

class HomeChefUpdateCategoriesError extends categoryStates {
  final String error;
  HomeChefUpdateCategoriesError(this.error);
}
