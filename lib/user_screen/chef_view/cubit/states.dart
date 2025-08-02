abstract class ChefViewStates {}

class ChefViewInitialStateStates extends ChefViewStates {}

class ChefViewLoadingState extends ChefViewStates {}
class ChefViewSuccessState extends ChefViewStates {

}
class ChefViewErrorState extends ChefViewStates {
  var error;

  ChefViewErrorState(this.error);
}

class GetMealInformationByIdLoadingState extends ChefViewStates {}
class GetMealInformationByIdSuccessState extends ChefViewStates {

}
class GetMealInformationByIdErrorState extends ChefViewStates {
  String error;

  GetMealInformationByIdErrorState(this.error);
}
class GetMealsByCategoriesLoadingState extends ChefViewStates {}
class GetMealsByCategoriesSuccessState extends ChefViewStates {

}
class GetMealsByCategoriesErrorState extends ChefViewStates {
  String error;

  GetMealsByCategoriesErrorState(this.error);
}