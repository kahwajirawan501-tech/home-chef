

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Home/state.dart';

import '../../Model/addressModel.dart';
import '../../shared/components/components.dart';
import '../../shared/network/local/cache_helper.dart';
import '../../shared/network/remote/dio_helper.dart';
import '../Model/CountModel.dart';
import '../Model/GroupedOrderModel.dart';
import '../Model/PendingGroupedOrdersModel.dart';
import '../Model/RunningOrderModel.dart';
import '../Model/reviewModel.dart';
import '../Model/statusOrder.dart';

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
  Map<String, int> revenueByPeriod = {'day': 0, 'week': 0, 'month': 0};


  Future<void> fetchSalesData(String period) async {
    emit(HomeChefSalesLoadingState());
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final apiPeriod = apiPeriods[period] ?? 'daily';

      final response = await DioHelper.getData(
        url: 'order/sales-summary',
        query: {'period': apiPeriod},
        token: token,
      );

      print("Raw response: ${response.data}");

      if (response.data != null && response.data['data'] != null) {
        // NEW: قراءة الإيراد
        final rev = response.data['revenue'];
        if (rev is int) {
          revenueByPeriod[period] = rev;
        } else if (rev is double) {
          revenueByPeriod[period] = rev.toInt();
        } else if (rev is String) {
          revenueByPeriod[period] = int.tryParse(rev) ?? 0;
        }

        final rawList = response.data['data'] as List;
        final parsedData = <String, int>{};
        for (var item in rawList) {
          final label = item['label']?.toString() ?? '';
          final value = item['value'];
          if (value is int)
            parsedData[label] = value;
          else if (value is double)
            parsedData[label] = value.toInt();
          else
          if (value is String) parsedData[label] = int.tryParse(value) ?? 0;
        }

        salesData[period] = parsedData;
        emit(HomeChefSalesSuccessState(response.data));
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

      runningOrderCount = response.data['count'] ?? 0;

      print("📊 Parsed Count: $runningOrderCount");

      emit(RunningOrderCountSuccessState());
    } catch (error) {
      print("❌ Error fetching running count: $error");
      emit(RunningOrderCountErrorState(error.toString()));
    }
  }

/////////////////////////////////////////////////////////////////////////
  PendingOrdersStatusModel? ordersStatusData;

  Future<void> fetchOrdersStatus() async {
    emit(OrdersStatusLoadingState());
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      print("🔐 Token: $token");
      final response = await DioHelper.getData(
        url: 'order/pending/count-by-status',
        token: token,
      );

      final status = PendingOrdersStatusModel.fromJson(response.data);
      ordersStatusData = status;
      emit(OrdersStatusSuccessState(status));
    } catch (e) {
      emit(OrdersStatusErrorState('فشل تحميل البيانات: ${e.toString()}'));
    }
  }

  /////////////////////////////////////////////////////////////////////////////
  GroupedPendingOrdersModel? groupedOrders;
  List<GroupedOrderModel> orders = [];

  Future<void> getGroupedOrdersByStatus(String statusKey,
      {bool emitLoading = true}) async {
    if (emitLoading) emit(GroupedPendingOrdersLoading());

    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final response = await DioHelper.getData(
        url: 'order/pending-grouped',
        token: token,
      );

      final rawData = response.data;
      groupedOrders = GroupedPendingOrdersModel.fromJson(rawData);

      if (groupedOrders!.groupedOrders.containsKey(statusKey)) {
        orders = groupedOrders!.groupedOrders[statusKey]!; // ✅ بيانات ناجحة
      } else {
        print("⚠️ لم يتم العثور على بيانات للحالة $statusKey");
        orders = []; // ✅ لتظهر رسالة "لا يوجد طلبات"
      }

      emit(GroupedPendingOrdersSuccess(groupedOrders!));
    } catch (e) {
      print("❌ فشل جلب الطلبات: $e");

      // ❌ لا تفرغ orders هنا
      emit(GroupedPendingOrdersError(e.toString()));
    }
  }

////////////////////////////////////////////////////////////////////////////

  List<RunningOrderModel> runningOrders = [];

  Future<void> getRunningOrders() async {
    emit(RunningOrderLoadingState());

    try {
      final token = CacheHelper.getData(key: 'accessToken');

      final response = await DioHelper.getData(
        url: 'order/running',
        token: token,
      );

      runningOrders = (response.data as List)
          .map((json) => RunningOrderModel.fromJson(json))
          .toList();

      emit(RunningOrderSuccessState(response.statusCode ?? 200, runningOrders));
    } catch (error) {
      emit(RunningOrderErrorState(error.toString()));
      print('Error fetching running orders: $error');
    }
  }

  ///////////////////////////////////////////////////all orders
  Future<void> getAllGroupedOrders() async {
    emit(GroupedPendingOrdersLoading());

    try {
      final token = CacheHelper.getData(key: 'accessToken');

      final response = await DioHelper.getData(
        url: 'order/pending-grouped',
        token: token,
      );

      final rawData = response.data;
      groupedOrders = GroupedPendingOrdersModel.fromJson(rawData);

      // 🟠 اجمع كل الطلبات من كل الحالات
      orders =
          groupedOrders!.groupedOrders.values.expand((list) => list).toList();

      emit(GroupedPendingOrdersSuccess(groupedOrders!));
    } catch (e) {
      print("❌ فشل جلب كل الطلبات: $e");
      emit(GroupedPendingOrdersError(e.toString()));
    }
  }

  ////////////////////////////////////////////////////////////
  GroupedOrderModel? order;

  Future<void> updateOrderStatus(String id, String status) async {
    emit(OrderStatusLoadingState());
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final response = await DioHelper.putData(
        url: 'order/$id/status',
        data: {"status": status},
        token: token,
      );

      if (order != null) {
        order = order!.copyWith(
          status: status,
          updatedAt: DateTime.now().toIso8601String(),
        );
        emit(OrderStatusSuccessState(response.statusCode ?? 200, order!));
      } else {
        emit(OrderStatusErrorState("الطلب غير موجود لتحديثه"));
      }
    } catch (e) {
      emit(OrderStatusErrorState("فشل في تحديث حالة الطلب: $e"));
    }
  }

  ////////////////////////////////////////////////

  Future<void> updateOrderRunningStatus(String id, String status) async {
    emit(OrderStatusRunningLoadingState());
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final response = await DioHelper.putData(
        url: 'order/$id/status',
        data: {"status": status},
        token: token,
      );

      final code = response.statusCode ?? 200;
      if (code < 200 || code >= 300) {
        emit(OrderStatusRunningErrorState('فشل التحديث. StatusCode: $code'));
        return;
      }

      // نجاح خفيف: فقط id + status
      emit(OrderStatusRunningSuccessState(id, status));

      // (اختياري) تحدّث عدادات عامة، تجاهل أي خطأ
      try {
        await Future.wait([
          fetchOrdersStatus(),
          getPendingOrderCount(),
          getRunningOrderCount(),
        ]);
      } catch (_) {}
    } catch (e) {
      emit(OrderStatusRunningErrorState("فشل في تحديث حالة الطلب: $e"));
    }
  }
  ///////////////////////////////////////////////
  Future<Map<String, dynamic>?> reviewDepositRequest({
    required String orderId,
    required String action, // "accept" أو "reject"
    String? reason,
  }) async {
    emit(OrderStatusLoadingState());

    try {
      final token = CacheHelper.getData(key: 'accessToken');

      final data = {
        "action": action,
      };
      if (reason != null && reason.trim().isNotEmpty) {
        data["rejectionReason"] = reason.trim();
      }

      final response = await DioHelper.putData(
        url: 'order/$orderId/review-deposit',
        data: data,
        token: token,
      );

      if (response.statusCode == 200) {
        // حدّث الحالة محليًا بنفس قيمة action (accept / reject)
        if (order != null) {
          order = order!.copyWith(
            status: action, // 👈 مو approved / rejected
            updatedAt: DateTime.now().toIso8601String(),
          );
        }

        emit(OrderStatusSuccessState(response.statusCode ?? 200, order!));
        showToast(
          text: action == "accept" ? "تم قبول العربون بنجاح" : "تم رفض العربون بنجاح",
          state: ToastStates.SUCCESS,
        );
        return response.data;
      } else {
        emit(OrderStatusErrorState("فشل في ${action == "accept" ? "قبول" : "رفض"} العربون"));
        showToast(
          text: "فشل في ${action == "accept" ? "قبول" : "رفض"} العربون",
          state: ToastStates.EROOR,
        );
        return null;
      }
    } catch (e) {
      emit(OrderStatusErrorState("خطأ أثناء ${action == "accept" ? "قبول" : "رفض"} العربون: $e"));
      showToast(
        text: "خطأ أثناء ${action == "accept" ? "قبول" : "رفض"} العربون: $e",
        state: ToastStates.EROOR,
      );
      return null;
    }
  }
///////////////////////////////////////////////////////////////////
//for get address by user
  List<AddressModel>address=[];
  Future<void> getAddressForUserBYId() async {
    emit(GetAddressLoadStateStates());
    print("GetAddressLoadStateStates");
    print(CacheHelper.getData(key: "id"));
    print(CacheHelper.getData(key: "accessToken"));
    await  DioHelper.getData(
      url: '/user/${CacheHelper.getData(key: "id")}/addresses',
      token: CacheHelper.getData(key:"accessToken"),
    ).then((value) {
      print(value.data);

      address = List<AddressModel>.from(
        value.data.map((item) => AddressModel.fromJson(item)),
      );

      print("GetAddressSucssessfullStateStates");
      emit(GetAddressSucssessfullStateStates());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("GetAddressErrorStateStates");
      emit(GetAddressErrorStateStates(message));
    });
  }
}