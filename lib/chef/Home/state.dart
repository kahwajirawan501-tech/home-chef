import 'dart:io';

import 'package:home_chef/chef/Model/PendingGroupedOrdersModel.dart';
import 'package:home_chef/chef/Model/RunningOrderModel.dart';
import 'package:home_chef/chef/Model/statusOrder.dart';

import '../Model/GroupedOrderModel.dart';
import '../Model/reviewModel.dart';

abstract class HomeChefSalesStates {}

class HomeChefSalesInitialState extends HomeChefSalesStates {}

class HomeChefSalesLoadingState extends HomeChefSalesStates {}
class HomeChefSalesSuccessState extends HomeChefSalesStates {

  var value;
  HomeChefSalesSuccessState(this.value);

}
class HomeChefSalesErrorState extends HomeChefSalesStates {
  var error;

  HomeChefSalesErrorState(this.error);
}
//////////////////////////////
class PendingOrderCountLoadingState extends HomeChefSalesStates {}

class PendingOrderCountSuccessState extends HomeChefSalesStates {}

class PendingOrderCountErrorState extends HomeChefSalesStates {
  final String error;
  PendingOrderCountErrorState(this.error);
}
//////////////////////////////////
class RunningOrderCountLoadingState extends HomeChefSalesStates {}

class RunningOrderCountSuccessState extends HomeChefSalesStates {}

class RunningOrderCountErrorState extends HomeChefSalesStates {
  final String error;
  RunningOrderCountErrorState(this.error);
}
/////////////////////////////////////////////

class OrdersStatusLoadingState extends HomeChefSalesStates {}

class OrdersStatusSuccessState extends HomeChefSalesStates {
  final PendingOrdersStatusModel data;

  OrdersStatusSuccessState(this.data);
}

class OrdersStatusErrorState extends HomeChefSalesStates {
  final String message;

  OrdersStatusErrorState(this.message);
}
//////////////////////////////////////////////////
class GroupedPendingOrdersLoading extends HomeChefSalesStates {}

class GroupedPendingOrdersSuccess extends HomeChefSalesStates {
  final GroupedPendingOrdersModel model;
  GroupedPendingOrdersSuccess(this.model);
}

class GroupedPendingOrdersError extends HomeChefSalesStates {
  final String message;
  GroupedPendingOrdersError(this.message);
}
///////////////////////////////////////////////////////////////////////////////


class RunningOrderLoadingState extends HomeChefSalesStates {}
class RunningOrderSuccessState extends HomeChefSalesStates {
  final int statusCode;
  final List<RunningOrderModel> orders;

  RunningOrderSuccessState(this.statusCode, this.orders);
}

class RunningOrderErrorState extends HomeChefSalesStates {
  var error;

  RunningOrderErrorState(this.error);
}
//////////////////////////////////////////////
class OrderStatusLoadingState extends HomeChefSalesStates {}
class OrderStatusSuccessState extends HomeChefSalesStates {
  final int statusCode;
  final GroupedOrderModel order;
  OrderStatusSuccessState(this.statusCode, this.order);
}

class OrderStatusErrorState extends HomeChefSalesStates {
  var error;

  OrderStatusErrorState(this.error);
}
//////////////////////////////////////////////
class OrderStatusRunningLoadingState extends HomeChefSalesStates {}

class OrderStatusRunningSuccessState extends HomeChefSalesStates {
  final String orderId;
  final String status;
  OrderStatusRunningSuccessState(this.orderId, this.status);
}

class OrderStatusRunningErrorState extends HomeChefSalesStates {
  final String message;
  OrderStatusRunningErrorState(this.message);
}
//////////////////////////////////////////////////////////////////
class GetAddressLoadStateStates extends HomeChefSalesStates {}

class GetAddressSucssessfullStateStates extends HomeChefSalesStates {

  GetAddressSucssessfullStateStates();
}

class GetAddressErrorStateStates extends HomeChefSalesStates {
  final String message;
  GetAddressErrorStateStates(this.message);
}
