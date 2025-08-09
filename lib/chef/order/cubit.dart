import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Model/orderModel.dart';
import 'package:home_chef/chef/order/state.dart';

import '../../shared/network/local/cache_helper.dart';
import '../../shared/network/remote/dio_helper.dart';

class OrderCubit extends Cubit<OrderStates> {
  OrderCubit() : super(OrderInitialState());

  static OrderCubit get(context) => BlocProvider.of(context);
  File? image;

  void updateImage(File file) {
    image = file;
    emit(OrderImageUpdatedState(image!));
  }

  List<OrderModel> orders = [];

  Future<void> getPendingOrder() async {
    emit(OrderLoadingState());

    try {
      final token = CacheHelper.getData(key: 'accessToken');

      final response = await DioHelper.getData(
        url: 'order/pending',
        token: token,
      );

      orders =
          (response.data as List).map((e) => OrderModel.fromJson(e)).toList();

      emit(OrderSuccessState(response.statusCode ?? 200, orders));
    } catch (error) {
      emit(OrderErrorState(error.toString()));
      print('Error fetching order: $error');
    }
  }

  /////////////////////////////////
  OrderModel? order;

  Future<void> getOrderById(String orderId) async {
    emit(OrderDetailsLoadingState());
    try {
      final token = CacheHelper.getData(key: 'accessToken');
      final response = await DioHelper.getData(
        url: 'order/by-id/$orderId',
        token: token,
      );

      // تأكد من بنية البيانات، هل هو كائن واحد؟ أم ضمن حقل 'order'؟
      order = OrderModel.fromJson(response.data); // أو response.data['order']

      emit(OrderDetailsSuccessState(response.statusCode ?? 200, order!));
    } catch (error) {
      emit(OrderDetailsErrorState(error.toString()));
      print('Error fetching order: $error');
    }
  }


///////////////////////////////////////////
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
        // ننسخ الطلب مع تعديل الحالة فقط
        final updatedOrder = OrderModel(
          id: order!.id,
          userId: order!.userId,
          deliveryPersonId: order!.deliveryPersonId,
          items: order!.items,
          addressId: order!.addressId,
          status: status,
          type: order!.type,
          deliveryMethod: order!.deliveryMethod,
          hiddenFromDelivery: order!.hiddenFromDelivery,
          hiddenFromUser: order!.hiddenFromUser,
          needsDeposit: order!.needsDeposit,
          rejectionReason: order!.rejectionReason,
          createdAt: order!.createdAt,
          updatedAt: DateTime.now().toIso8601String(),
          user: order!.user,
          detailedItems: order!.detailedItems,
          address: order!.address,
          note: order!.note,
        );

        order = updatedOrder;
        emit(OrderStatusSuccessState(response.statusCode ?? 200, order!));
      } else {
        emit(OrderStatusErrorState("الطلب غير موجود لتحديثه"));
      }
    } catch (e) {
      emit(OrderStatusErrorState("فشل في تحديث حالة الطلب"));
    }
  }
}
