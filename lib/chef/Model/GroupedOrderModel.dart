import 'package:home_chef/chef/Model/GroupedOrderItem.dart' show GroupedOrderItem;

import '../../Model/user_Model.dart';

class GroupedOrderModel {
  final String id;
  final UserModel? user;
  final List<GroupedOrderItem> items;
  final String? addressId;

  final String status;
  final String type;
  final String deliveryMethod;
  final bool hiddenFromDelivery;
  final bool hiddenFromUser;
  final bool needsDeposit;
  final String? rejectionReason;

  final String createdAt;
  final String updatedAt;

  final String? timeText;
  final String? dateText;

  // حقل اختياري لربط صورة الإيصال
  final String? depositReceiptImage;

  GroupedOrderModel({
    required this.id,
    required this.user,
    required this.items,
    this.addressId,
    required this.status,
    required this.type,
    required this.deliveryMethod,
    required this.hiddenFromDelivery,
    required this.hiddenFromUser,
    required this.needsDeposit,
    this.rejectionReason,
    required this.createdAt,
    required this.updatedAt,
    this.timeText,
    this.dateText,
    this.depositReceiptImage, // حقل اختياري
  });

  factory GroupedOrderModel.fromJson(Map<String, dynamic> json) {
    return GroupedOrderModel(
      id: json['_id'] as String,
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      items: (json['items'] as List? ?? [])
          .map((e) => GroupedOrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      addressId: json['addressId'] as String?,
      status: json['status'] as String? ?? '',
      type: json['type'] as String? ?? '',
      deliveryMethod: json['deliveryMethod'] as String? ?? '',
      hiddenFromDelivery: json['hiddenFromDelivery'] as bool? ?? false,
      hiddenFromUser: json['hiddenFromUser'] as bool? ?? false,
      needsDeposit: json['needsDeposit'] as bool? ?? false,
      rejectionReason: json['rejectionReason'] as String?,
      createdAt: json['createdAt'] as String? ?? '',
      updatedAt: json['updatedAt'] as String? ?? '',
      timeText: json['time'] as String?,
      dateText: json['date'] as String?,
      depositReceiptImage: json['depositReceiptImage'] as String?, // يتم إضافة الحقل هنا
    );
  }

  GroupedOrderModel copyWith({
    String? status,
    String? updatedAt,
    bool? hiddenFromDelivery,
    bool? hiddenFromUser,
    String? rejectionReason,
    String? depositReceiptImage, // إضافة هذا الحقل إلى copyWith
  }) {
    return GroupedOrderModel(
      id: id,
      user: user,
      items: items,
      addressId: addressId,
      status: status ?? this.status,
      type: type,
      deliveryMethod: deliveryMethod,
      hiddenFromDelivery: hiddenFromDelivery ?? this.hiddenFromDelivery,
      hiddenFromUser: hiddenFromUser ?? this.hiddenFromUser,
      needsDeposit: needsDeposit,
      rejectionReason: rejectionReason ?? this.rejectionReason,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      timeText: timeText,
      dateText: dateText,
      depositReceiptImage: depositReceiptImage ?? this.depositReceiptImage, // التأكد من نسخ هذا الحقل أيضًا
    );
  }
}
