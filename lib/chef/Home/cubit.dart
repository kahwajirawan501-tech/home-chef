import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Home/state.dart';
import 'package:home_chef/chef/Model/CountModel.dart';
import 'package:home_chef/chef/item/state.dart';

import '../../shared/network/local/cache_helper.dart';
import '../../shared/network/remote/dio_helper.dart';

class HomeChefSalesCubit extends Cubit<HomeChefSalesStates> {
  HomeChefSalesCubit() : super(HomeChefSalesInitialState());

  static HomeChefSalesCubit get(context) => BlocProvider.of(context);

  // Map لتخزين البيانات حسب نوع الفترة (يومي/أسبوعي/شهري)
  Map<String, Map<String, int>> salesData = {
    'day': {},
    'week': {},
    'month': {},
  };
  final Map<String, String> apiPeriods = {
    'day': 'daily',
    'week': 'weekly',
    'month': 'monthly',
  };

  Future<void> fetchSalesData(String period) async {
    emit(HomeChefSalesLoadingState());

    try {
      final token = CacheHelper.getData(key: 'accessToken');

      final apiPeriod = apiPeriods[period] ?? 'daily';

      final response = await DioHelper.getData(
        url: 'order/sales-summary',
        query: {
          'period': apiPeriod,
        },
        token: token,
      );


      print("Raw response: ${response.data}");

      if (response.data != null && response.data['data'] != null) {
        final rawList = response.data['data'] as List;

        final parsedData = <String, int>{};
        for (var item in rawList) {
          final label = item['label']?.toString() ?? '';
          final value = item['value'];
          if (value is int) {
            parsedData[label] = value;
          } else if (value is double) {
            parsedData[label] = value.toInt();
          } else if (value is String) {
            parsedData[label] = int.tryParse(value) ?? 0;
          }
        }


        salesData[period] = parsedData;

        emit(HomeChefSalesSuccessState(response.data));
        print("✅ Sales data fetched for $period");
        print("🚀 API data for $period: $rawList");
      } else {
        throw Exception("Invalid response format");
      }
    } catch (e) {
      emit(HomeChefSalesErrorState(e.toString()));
      print("❌ Error in fetchSalesData: $e");
    }
  }

///////////////////////////////////
  int? pendingOrderCount;

  Future<void> getPendingOrderCount() async {
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      print("🔐 Token: $token"); // ✅ تأكيد التوكن

      final response = await DioHelper.getData(
        url: 'order/pending/count',
        token: token,
      );

      print("📦 Response: ${response.data}"); // ✅ تأكيد استلام الداتا

      final countModel = CountModel.fromJson(response.data);
      pendingOrderCount = countModel.count;

      print("📊 Parsed Count: $pendingOrderCount"); // ✅ تأكيد تحويل الداتا

      emit(PendingOrderCountSuccessState()); // ✅ نجاح
    } catch (error) {
      print("❌ Error fetching pending count: $error"); // ✅ طباعة الخطأ
      emit(PendingOrderCountErrorState(error.toString()));
    }
  }

///////////////////////////////////
  int? runningOrderCount;
  Future<void> getRunningOrderCount() async {
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      print("🔐 Token: $token");

      final response = await DioHelper.getData(
        url: 'order/running/count',
        token: token,
      );

      print("📦 Raw response: ${response.data}");
      print("📦 Type: ${response.data.runtimeType}");

      // ✅ نحول الـ String إلى int مباشرة
      runningOrderCount = int.tryParse(response.data.toString()) ?? 0;

      print("📊 Parsed Count: $runningOrderCount");

      emit(RunningOrderCountSuccessState());
    } catch (error) {
      print("❌ Error fetching running count: $error");
      emit(RunningOrderCountErrorState(error.toString()));
    }
  }


}