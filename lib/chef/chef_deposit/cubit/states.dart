// lib/chef/Home/state.dart

abstract class HomeChefUpdateDepositStates {}

class HomeChefUpdateDepositInitial extends HomeChefUpdateDepositStates {}

class HomeChefUpdateDepositLoading extends HomeChefUpdateDepositStates {}

class HomeChefUpdateDepositSaved extends HomeChefUpdateDepositStates {}

class HomeChefUpdateDepositError extends HomeChefUpdateDepositStates {
  final String errorMessage;
  HomeChefUpdateDepositError(this.errorMessage);
}
