abstract class SplashStates {}

class SplashInitialStateStates extends SplashStates {}
class SplashLoadingState extends SplashStates {}
class SplashSuccessState extends SplashStates {

}
class SplashErrorState extends SplashStates {
  var error;

  SplashErrorState(this.error);
}

class GetCategoriesLoadingState extends SplashStates {}
class GetCategoriesSuccessState extends SplashStates {

}
class GetCategoriesErrorState extends SplashStates {
  String message;

  GetCategoriesErrorState(this.message);
}

class UserInformationByIdLoadingState extends SplashStates {}
class UserInformationByIdSuccessState extends SplashStates {

}
class UserInformationByIdErrorState extends SplashStates {
  String  message;

  UserInformationByIdErrorState(this.message);
}

class GetChefByCategoriesLoadingState extends SplashStates {}
class GetChefByCategoriesSuccessState extends SplashStates {

}
class GetChefByCategoriesErrorState extends SplashStates {
  String  message;

  GetChefByCategoriesErrorState(this.message);
}
class SplashInitial extends SplashStates {}

class NotificationSplashLoading extends SplashStates {}

class NotificationSplashSuccess extends SplashStates {}

class NotificationSplashFailure extends SplashStates {
   String error;
  NotificationSplashFailure(this.error);
}
class LogoutLoadingState extends SplashStates {

}
class LogoutSucssessfullStateStates extends SplashStates {

}
class LogoutErrorStateStates extends SplashStates {

  LogoutErrorStateStates();
}