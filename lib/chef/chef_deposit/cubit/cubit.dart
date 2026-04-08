import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/chef_deposit/cubit/states.dart';
import '../../../shared/network/local/cache_helper.dart';
import '../../../shared/network/remote/dio_helper.dart';

class DepositCubit extends Cubit<HomeChefUpdateDepositStates> {
  DepositCubit() : super(HomeChefUpdateDepositInitial());

  static DepositCubit of(context) => BlocProvider.of<DepositCubit>(context);

  Future<void> updateDepositSettings({
    required String depositThreshold,
    required String depositPercentage,
  }) async {
    emit(HomeChefUpdateDepositLoading()); // بداية التحميل

    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final chefId = CacheHelper.getData(key: 'id') ?? CacheHelper.getData(key: 'chefId');

      if (token == null || token.toString().isEmpty) {
        emit(HomeChefUpdateDepositError('لا يوجد توكن'));
        return;
      }

      if (chefId == null || chefId.toString().isEmpty) {
        emit(HomeChefUpdateDepositError('لا يوجد Chef ID'));
        return;
      }

      // التحقق من أن depositThreshold و depositPercentage أرقام صحيحة
      int threshold = int.tryParse(depositThreshold) ?? 0;
      int percentage = int.tryParse(depositPercentage) ?? 0;

      if (threshold == 0 || percentage == 0) {
        emit(HomeChefUpdateDepositError('الحد الأدنى للإيداع والنسبة يجب أن يكونا أرقامًا صحيحة'));
        return;
      }

      // جلب البيانات القديمة للبروفايل
      final profileRes = await DioHelper.getData(
        url: 'user/$chefId',
        token: token,
      );
      final p = profileRes.data;

      // بناء البيانات الجديدة مع القيم المدخلة
      final body = {
        "fullName": p["fullName"],
        "description": p["description"],
        "phoneNumber": p["phoneNumber"],
        "profileImage": p["profileImage"],
        "addressId": (p["addresses"] is List && p["addresses"].isNotEmpty)
            ? p["addresses"][0]["_id"]
            : p["addressId"],
        "categories": (p["categories"] is List) ? p["categories"] : [],
        "depositThreshold": threshold,
        "depositPercentage": percentage,
        "available": p["available"] ?? true,
      };

      // إرسال البيانات للتحديث
      await DioHelper.putData(
        url: 'user/chef',
        data: body,
        token: token,
      );

      emit(HomeChefUpdateDepositSaved()); // عند التحديث بنجاح
    } catch (e) {
      emit(HomeChefUpdateDepositError(e.toString())); // في حالة حدوث خطأ
    }
  }
}
