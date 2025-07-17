abstract class DepositReceiversStates {}

class DepositReceiversInitialStateStates extends DepositReceiversStates {}

class GetDepositReceiversLoadingState extends DepositReceiversStates {}
class GetDepositReceiversSuccessState extends DepositReceiversStates {

}
class GetDepositReceiversErrorState extends DepositReceiversStates {
  var error;

  GetDepositReceiversErrorState(this.error);
}


class DeleteDepositReceiversLoadingState extends DepositReceiversStates {}
class DeleteDepositReceiversSuccessState extends DepositReceiversStates {

}
class DeleteDepositReceiversErrorState extends DepositReceiversStates {
  var error;

  DeleteDepositReceiversErrorState(this.error);
}

class UpdateDepositReceiversLoadingState extends DepositReceiversStates {}
class UpdateDeleteDepositReceiversSuccessState extends DepositReceiversStates {

}
class UpdateDeleteDepositReceiversErrorState extends DepositReceiversStates {
  var error;

  UpdateDeleteDepositReceiversErrorState(this.error);
}

class AddDepositReceiversLoadingState extends DepositReceiversStates {}
class AddDepositReceiversSuccessState extends DepositReceiversStates {

}
class AddDepositReceiversErrorState extends DepositReceiversStates {
  var error;

  AddDepositReceiversErrorState(this.error);
}