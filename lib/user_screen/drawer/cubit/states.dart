abstract class  DrawerStates {}

class DrawerInitialStateStates extends DrawerStates {}

class DrawerLoadingState extends DrawerStates {}
class DrawerSuccessState extends DrawerStates {

}
class DrawerErrorState extends DrawerStates {
  var error;

  DrawerErrorState(this.error);
}


class PutUpdateProfileLoadingState extends DrawerStates {}
class PutUpdateProfileSuccessState extends DrawerStates {
var data;
PutUpdateProfileSuccessState(this.data);
}
class PutUpdateProfileErrorState extends DrawerStates {
  String error;

  PutUpdateProfileErrorState(this.error);
}

class PostFileLoadStateStates extends DrawerStates {

}
class PostFileSucssessfullStateStates extends DrawerStates {

}
class PostFileErrorStateStates extends DrawerStates {

   String message;
  PostFileErrorStateStates( this.message);
}

class AddAddressLoadStateStates extends DrawerStates {

}
class AddAddressSucssessfullStateStates extends DrawerStates {
  final bool deliveryAvailable;

  AddAddressSucssessfullStateStates({required this.deliveryAvailable});

}
class AddAddressErrorStateStates extends DrawerStates {
  String message;
  AddAddressErrorStateStates(this.message);
}


class GetAddressLoadStateStates extends DrawerStates {

}
class GetAddressSucssessfullStateStates extends DrawerStates {

}
class GetAddressErrorStateStates extends DrawerStates {
 String message;
  GetAddressErrorStateStates(this.message);
}

class DeleteAddressLoadStateStates extends DrawerStates {

}
class DeleteAddressSucssessfullStateStates extends DrawerStates {

}
class DeleteAddressErrorStateStates extends DrawerStates {
  String message;
  DeleteAddressErrorStateStates(this.message);
}


class GetNotificationLoadStateStates extends DrawerStates {

}
class GetNotificationSucssessfullStateStates extends DrawerStates {

}
class GetNotificationErrorStateStates extends DrawerStates {
String message;
  GetNotificationErrorStateStates(this.message);
}

class UserInformationByIdLoadingState extends DrawerStates {}
class UserInformationByIdSuccessState extends DrawerStates {

}
class UserInformationByIdErrorState extends DrawerStates {
  var error;

  UserInformationByIdErrorState(this.error);
}
class LocationUpdatedState extends DrawerStates {

}
class LocationLoadState extends DrawerStates {

}
class LocationErrorState extends DrawerStates {
String ms;
LocationErrorState(this.ms);
}



class PutUpdateLocationLoadingState extends DrawerStates {}
class PutUpdateLocationSuccessState extends DrawerStates {
  var data;
  PutUpdateLocationSuccessState(this.data);
}
class PutUpdateLocationErrorState extends DrawerStates {
  String error;

  PutUpdateLocationErrorState(this.error);
}

class GetOrderGoingLoadStateStates extends DrawerStates {

}
class GetOrderGoingSucssessfullStateStates extends DrawerStates {

}
class GetOrderGoingErrorStateStates extends DrawerStates {
   String message;
  GetOrderGoingErrorStateStates(this.message);
}


class GetOrderHistoryLoadStateStates extends DrawerStates {

}
class GetOrderHistorySucssessfullStateStates extends DrawerStates {

}
class GetOrderHistoryErrorStateStates extends DrawerStates {
  String  message;
  GetOrderHistoryErrorStateStates(this.message);
}

class postRatingLoadStateStates extends DrawerStates {

}
class postRatingSucssessfullStateStates extends DrawerStates {

}
class postRatingErrorStateStates extends DrawerStates {
  String message;
  postRatingErrorStateStates(this.message);
}

class DeletedOrderUserLoadingState extends DrawerStates {

}
class DeletedOrderUserSucssessfullStateStates extends DrawerStates {

}
class DeletedOrderUserErrorStateStates extends DrawerStates {
  String massege;
  DeletedOrderUserErrorStateStates(this.massege);
}


