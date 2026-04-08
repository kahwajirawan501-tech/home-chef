import 'package:home_chef/Model/user_Model.dart';

class RunningOrderModel {
  final String id;
  final UserModel user;
  final List<OrderItem> items;
  final String status;
  final String type;
  final String deliveryMethod;
  final String createdAt;
  RunningOrderModel({
    required this.id,
    required this.user,
    required this.items,
    required this.status,
    required this.type,
    required this.deliveryMethod,
    required this.createdAt,
  });

  factory RunningOrderModel.fromJson(Map<String, dynamic> json) {
    return RunningOrderModel(
      id: json['_id'],
      user: UserModel.fromJson(json['user']),
      items: (json['items'] as List).map((e) => OrderItem.fromJson(e)).toList(),
      status: json['status'],
      type: json['type'],
      deliveryMethod: json['deliveryMethod'],
      createdAt: json['createdAt'],
    );
  }
}



class OrderItem {
  final String id;
  final Meal meal;
  final int quantity;

  OrderItem({
    required this.id,
    required this.meal,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['_id'],
      meal: Meal.fromJson(json['meal']),
      quantity: json['quantity'],
    );
  }
}

class Meal {
  final String id;
  final String name;
  final int price;
  final String details;

  Meal({
    required this.id,
    required this.name,
    required this.price,
    required this.details,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['_id'],
      name: json['name'],
      price: json['price'],
      details: json['details'],
    );
  }
}
