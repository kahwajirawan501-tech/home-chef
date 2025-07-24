abstract class SearchStates {}

class SearchInitialStateStates extends SearchStates {}

class SearchLoadingState extends SearchStates {}
class SearchSuccessState extends SearchStates {

}
class SearchErrorState extends SearchStates {
  var error;

  SearchErrorState(this.error);
}


class SuggestedChefLoadingState extends SearchStates {}
class SuggestedChefSuccessState extends SearchStates {

}
class SuggestedChefErrorState extends SearchStates {
  var error;

  SuggestedChefErrorState(this.error);
}



class SearchChefOrDishesLoadingState extends SearchStates {}
class SearchChefOrDishesSuccessState extends SearchStates {

}
class SearchChefOrDishesErrorState extends SearchStates {
  var error;

  SearchChefOrDishesErrorState(this.error);
}