abstract class DeliveryStates {}

class DeliveryInitialStateStates extends DeliveryStates {}

class DeliveryLoadingState extends DeliveryStates {}
class DeliverySuccessState extends DeliveryStates {

}
class DeliveryErrorState extends DeliveryStates {
  var error;

  DeliveryErrorState(this.error);
}

class PendingDeliveryLoadingState extends DeliveryStates {}
class PendingDeliverySuccessState extends DeliveryStates {

}
class PendingDeliveryErrorState extends DeliveryStates {
  var error;

  PendingDeliveryErrorState(this.error);
}

class AcceptDeliveryLoadingState extends DeliveryStates {}
class AcceptDeliverySuccessState extends DeliveryStates {

}
class AcceptDeliveryErrorState extends DeliveryStates {
  var error;

  AcceptDeliveryErrorState(this.error);
}


class AcceptOrderDeliveryLoadingState extends DeliveryStates {}
class AcceptOrderDeliverySuccessState extends DeliveryStates {

}
class AcceptOrderDeliveryErrorState extends DeliveryStates {
  var error;

  AcceptOrderDeliveryErrorState(this.error);
}

class MarkPickedUpOrderLoadingState extends DeliveryStates {}
class MarkPickedUpOrderSuccessState extends DeliveryStates {

}
class MarkPickedUpOrderErrorState extends DeliveryStates {
  var error;

  MarkPickedUpOrderErrorState(this.error);
}

class MarkDeliveredOrderLoadingState extends DeliveryStates {}
class MarkDeliveredOrderSuccessState extends DeliveryStates {

}
class MarkDeliveredOrderErrorState extends DeliveryStates {
  var error;

  MarkDeliveredOrderErrorState(this.error);
}


class DeletedDeliveryLoadingState extends DeliveryStates {}
class DeletedDeliverySuccessState extends DeliveryStates {

}
class DeletedDeliveryErrorState extends DeliveryStates {
  var error;

  DeletedDeliveryErrorState(this.error);
}