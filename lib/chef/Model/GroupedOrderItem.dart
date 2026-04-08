import 'package:home_chef/chef/Model/GroupedMeal.dart';


class GroupedOrderItem {
  final String id;
  final MealForOrderModel meal;
  final int quantity;
  final String? note;

  GroupedOrderItem({
    required this.id,
    required this.meal,
    required this.quantity,
    this.note,
  });

  factory GroupedOrderItem.fromJson(Map<String, dynamic> json) {
    return GroupedOrderItem(
      id: json['_id'],
      meal: MealForOrderModel.fromJson(json['meal']),
      quantity: json['quantity'],
      note: json['note'],
    );
  }
}
