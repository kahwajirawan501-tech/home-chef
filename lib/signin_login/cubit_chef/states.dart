abstract class ChefSubmitStates {}

class ChefSubmitInitialStateStates extends ChefSubmitStates {}

class ChefSubmitLoadingState extends ChefSubmitStates {}
class ChefSubmitSuccessState extends ChefSubmitStates {

}
class ChefSubmitErrorState extends ChefSubmitStates {
  var error;

  ChefSubmitErrorState(this.error);
}

class ChefSubmitPDFLoadingState extends ChefSubmitStates {}
class ChefSubmitPDFSuccessState extends ChefSubmitStates {

}
class ChefSubmitPDFErrorState extends ChefSubmitStates {
  var error;

  ChefSubmitPDFErrorState(this.error);
}


