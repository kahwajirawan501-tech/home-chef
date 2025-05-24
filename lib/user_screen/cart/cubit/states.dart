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
  var error;

  OrderErrorState(this.error);
}