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
  final int statusCode;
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
