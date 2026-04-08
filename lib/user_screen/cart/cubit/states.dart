abstract class CartStates {}

class CartInitialStateStates extends CartStates {}

class CartLoadingState extends CartStates {}
class CartSuccessState extends CartStates {

}
class CartErrorState extends CartStates {
  var error;

  CartErrorState(this.error);
}


class CartRemoveLoadingState extends CartStates {}
class CartRemoveSuccessState extends CartStates {

}
class CartRemoveErrorState extends CartStates {
  var error;

  CartRemoveErrorState(this.error);
}


class CartUpdateLoadingState extends CartStates {}
class CartUpdateSuccessState extends CartStates {

}
class CartUpdateErrorState extends CartStates {
  var error;

  CartUpdateErrorState(this.error);
}

class OrderLoadingState extends CartStates {}
class OrderSuccessState extends CartStates {

}
class OrderErrorState extends CartStates {
  String error;

  OrderErrorState(this.error);
}


class DepositForOkyOrderLoadingState extends CartStates {}
class DepositForOkySuccessState extends CartStates {

}
class DepositForOkyOrderErrorState extends CartStates {
  String error;

  DepositForOkyOrderErrorState(this.error);
}


class PostImageAsFileForDepositLoadStateStates extends CartStates {}
class PostImageAsFileForDepositSuccessState extends CartStates {

}
class PostImageAsFileForDepositOrderErrorState extends CartStates {
  String error;

  PostImageAsFileForDepositOrderErrorState(this.error);
}

class PutImageForDepositLoadStateStates extends CartStates {}
class PutImageForDepositSuccessState extends CartStates {

}
class PutImageForDepositOrderErrorState extends CartStates {
  String error;

  PutImageForDepositOrderErrorState(this.error);
}

class GetReviewMealLoadingState extends CartStates {}
class GetReviewMealSuccessState extends CartStates {

}
class GetReviewMealErrorState extends CartStates {
  var error;

  GetReviewMealErrorState(this.error);
}