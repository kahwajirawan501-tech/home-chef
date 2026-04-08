abstract class HomeStates {}

class HomeInitialStateStates extends HomeStates {}

class HomeLoadingState extends HomeStates {}
class HomeSuccessState extends HomeStates {

}
class HomeErrorState extends HomeStates {
  var error;

  HomeErrorState(this.error);
}


// class GetChefByCategoriesLoadingState extends HomeStates {}
// class GetChefByCategoriesSuccessState extends HomeStates {
//
// }
// class GetChefByCategoriesErrorState extends HomeStates {
//   var error;
//
//   GetChefByCategoriesErrorState(this.error);
// }


class GetChefByIdLoadingState extends HomeStates {}
class GetChefByIdSuccessState extends HomeStates {

}
class GetChefByIdErrorState extends HomeStates {
  var error;

  GetChefByIdErrorState(this.error);
}


