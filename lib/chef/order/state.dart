import 'dart:io';

import 'package:home_chef/chef/Model/orderModel.dart';



abstract class OrderStates {}

class OrderInitialState extends OrderStates {}

class OrderLoadingState extends OrderStates {}
class OrderSuccessState extends OrderStates {
  final int statusCode;
  final List<OrderModel> orders;

  OrderSuccessState(this.statusCode, this.orders);
}

class OrderErrorState extends OrderStates {
  var error;

  OrderErrorState(this.error);
}
/////////////////////////////////////

class OrderDetailsLoadingState extends OrderStates {}
class OrderDetailsSuccessState extends OrderStates {
  final int statusCode;
  final OrderModel order;
  OrderDetailsSuccessState(this.statusCode, this.order);
}

class OrderDetailsErrorState extends OrderStates {
  var error;

  OrderDetailsErrorState(this.error);
}
class OrderImageUpdatedState extends OrderStates {
  final File image;
  OrderImageUpdatedState(this.image);
}
//////////////////////////////////////////////
class OrderStatusLoadingState extends OrderStates {}
class OrderStatusSuccessState extends OrderStates {
  final int statusCode;
  final OrderModel order;
  OrderStatusSuccessState(this.statusCode, this.order);
}

class OrderStatusErrorState extends OrderStates {
  var error;

  OrderStatusErrorState(this.error);
}

//////////////////////////////////////////////