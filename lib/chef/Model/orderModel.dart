import 'package:home_chef/Model/user_Model.dart';
import 'package:home_chef/chef/Model/MealModel.dart';
import '../../delivery/model/acceptOrder.dart';
import 'OrderItemModel.dart'; // افترضنا فيه AddressModel و OrderItemModel

class OrderModel {
  final String id;
  final String userId;
  final String? deliveryPersonId;
  final List<Map<String, dynamic>> items; // مبسط للتحديث
  final String addressId;
  final String status;
  final String type;
  final String deliveryMethod;
  final bool hiddenFromDelivery;
  final bool hiddenFromUser;
  final bool needsDeposit;
  final String? rejectionReason;
  final String createdAt;
  final String updatedAt;

  // للحالة الغنية (العرض فقط)
  final UserModel? user;
  final List<OrderItemModel>? detailedItems;
  final Address? address;
  final String? note;

  OrderModel({
    required this.id,
    required this.userId,
    this.deliveryPersonId,
    required this.items,
    required this.addressId,
    required this.status,
    required this.type,
    required this.deliveryMethod,
    required this.hiddenFromDelivery,
    required this.hiddenFromUser,
    required this.needsDeposit,
    this.rejectionReason,
    required this.createdAt,
    required this.updatedAt,
    this.user,
    this.detailedItems,
    this.address,
    this.note,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id'] ?? '',
      userId: json['userId'] is String
          ? json['userId']
          : (json['user']?['_id'] ?? ''),
      deliveryPersonId: json['deliveryPersonId'],
      items: List<Map<String, dynamic>>.from(json['items'] ?? []),
      addressId: json['addressId'] is String
          ? json['addressId']
          : (json['address']?['_id'] ?? ''),
      status: json['status'] ?? '',
      type: json['type'] ?? '',
      deliveryMethod: json['deliveryMethod'] ?? '',
      hiddenFromDelivery: json['hiddenFromDelivery'] ?? false,
      hiddenFromUser: json['hiddenFromUser'] ?? false,
      needsDeposit: json['needsDeposit'] ?? false,
      rejectionReason: json['rejectionReason'],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      detailedItems: json['items'] != null
          ? (json['items'] as List)
          .map((e) => OrderItemModel.fromJson(e))
          .toList()
          : null,
      address: json['address'] != null
          ? Address.fromJson(json['address'])
          : null,
      note: json['note'],
    );
  }
}
