import 'package:home_chef/chef/Model/MealModel.dart';

class OrderItemModel {
  final String id;
  final MealModel meal;
  final int quantity;
  final String? note;

  OrderItemModel({
    required this.id,
    required this.meal,
    required this.quantity,
    this.note,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['_id'] ?? '',
      meal: MealModel.fromJson(json['meal'] ?? {}),
      quantity: json['quantity'] ?? 0,
      note: json['note'],
    );
  }
}
