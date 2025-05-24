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
  var error;

  GetCategoriesErrorState(this.error);
}

class UserInformationByIdLoadingState extends SplashStates {}
class UserInformationByIdSuccessState extends SplashStates {

}
class UserInformationByIdErrorState extends SplashStates {
  var error;

  UserInformationByIdErrorState(this.error);
}

class GetChefByCategoriesLoadingState extends SplashStates {}
class GetChefByCategoriesSuccessState extends SplashStates {

}
class GetChefByCategoriesErrorState extends SplashStates {
  var error;

  GetChefByCategoriesErrorState(this.error);
}
class SplashInitial extends SplashStates {}

class NotificationSplashLoading extends SplashStates {}

class NotificationSplashSuccess extends SplashStates {}

class NotificationSplashFailure extends SplashStates {
  final String error;
  NotificationSplashFailure(this.error);
}