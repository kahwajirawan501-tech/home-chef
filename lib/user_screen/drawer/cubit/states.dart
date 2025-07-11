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
  var error;

  PutUpdateProfileErrorState(this.error);
}

class PostFileLoadStateStates extends DrawerStates {

}
class PostFileSucssessfullStateStates extends DrawerStates {

}
class PostFileErrorStateStates extends DrawerStates {
  final int statusCode;
  final String message;
  PostFileErrorStateStates(this.statusCode, this.message);
}

class AddAddressLoadStateStates extends DrawerStates {

}
class AddAddressSucssessfullStateStates extends DrawerStates {

}
class AddAddressErrorStateStates extends DrawerStates {
  var statusCode;
  AddAddressErrorStateStates(this.statusCode);
}


class GetAddressLoadStateStates extends DrawerStates {

}
class GetAddressSucssessfullStateStates extends DrawerStates {

}
class GetAddressErrorStateStates extends DrawerStates {
  final int statusCode;
  GetAddressErrorStateStates(this.statusCode);
}

class DeleteAddressLoadStateStates extends DrawerStates {

}
class DeleteAddressSucssessfullStateStates extends DrawerStates {

}
class DeleteAddressErrorStateStates extends DrawerStates {
  final int statusCode;
  DeleteAddressErrorStateStates(this.statusCode);
}


class GetNotificationLoadStateStates extends DrawerStates {

}
class GetNotificationSucssessfullStateStates extends DrawerStates {

}
class GetNotificationErrorStateStates extends DrawerStates {
  final int statusCode;
  GetNotificationErrorStateStates(this.statusCode);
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


class PutUpdateLocationLoadingState extends DrawerStates {}
class PutUpdateLocationSuccessState extends DrawerStates {
  var data;
  PutUpdateLocationSuccessState(this.data);
}
class PutUpdateLocationErrorState extends DrawerStates {
  var error;

  PutUpdateLocationErrorState(this.error);
}

class GetOrderGoingLoadStateStates extends DrawerStates {

}
class GetOrderGoingSucssessfullStateStates extends DrawerStates {

}
class GetOrderGoingErrorStateStates extends DrawerStates {
  final int statusCode;
  GetOrderGoingErrorStateStates(this.statusCode);
}


class GetOrderHistoryLoadStateStates extends DrawerStates {

}
class GetOrderHistorySucssessfullStateStates extends DrawerStates {

}
class GetOrderHistoryErrorStateStates extends DrawerStates {
  final  statusCode;
  GetOrderHistoryErrorStateStates(this.statusCode);
}

class postRatingLoadStateStates extends DrawerStates {

}
class postRatingSucssessfullStateStates extends DrawerStates {

}
class postRatingErrorStateStates extends DrawerStates {
  final int statusCode;
  postRatingErrorStateStates(this.statusCode);
}

class DeletedOrderUserLoadingState extends DrawerStates {

}
class DeletedOrderUserSucssessfullStateStates extends DrawerStates {

}
class DeletedOrderUserErrorStateStates extends DrawerStates {
  final int statusCode;
  DeletedOrderUserErrorStateStates(this.statusCode);
}