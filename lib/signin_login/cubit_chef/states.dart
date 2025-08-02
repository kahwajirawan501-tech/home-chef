abstract class ChefSubmitStates {}

class ChefSubmitInitialStateStates extends ChefSubmitStates {}

class ChefSubmitLoadingState extends ChefSubmitStates {}
class ChefSubmitSuccessState extends ChefSubmitStates {

}
class ChefSubmitErrorState extends ChefSubmitStates {
  String message;

  ChefSubmitErrorState(this.message);
}

class ChefSubmitPDFLoadingState extends ChefSubmitStates {}
class ChefSubmitPDFSuccessState extends ChefSubmitStates {

}
class ChefSubmitPDFErrorState extends ChefSubmitStates {
  String message;

  ChefSubmitPDFErrorState(this.message);
}


