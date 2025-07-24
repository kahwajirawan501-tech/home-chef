abstract class LocationStates {}

class LocationInitialStateStates extends LocationStates {}

class LocationLoadingState extends LocationStates {}
class LocationSuccessState extends LocationStates {

}
class LocationUpdatedState extends LocationStates {

}
class LocationErrorState extends LocationStates {
  var error;

  LocationErrorState(this.error);
}

class DeliveryLocationUnavailableState extends LocationStates {}
