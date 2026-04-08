
import 'package:home_chef/chef/Model/GroupedOrderModel.dart';

class GroupedPendingOrdersModel {
  final Map<String, List<GroupedOrderModel>> groupedOrders;

  GroupedPendingOrdersModel({required this.groupedOrders});

  factory GroupedPendingOrdersModel.fromJson(Map<String, dynamic> json) {
    final result = <String, List<GroupedOrderModel>>{};

    json.forEach((key, value) {
      if (value is List) {
        result[key] = value.map((e) => GroupedOrderModel.fromJson(e)).toList();
      }
    });

    return GroupedPendingOrdersModel(groupedOrders: result);
  }
}
