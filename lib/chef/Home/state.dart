import 'dart:io';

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