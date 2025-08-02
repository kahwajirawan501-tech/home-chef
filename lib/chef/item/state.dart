import 'dart:io';

abstract class HomeChefAddItemStates {}

class HomeChefAddItemInitialState extends HomeChefAddItemStates {}

class HomeChefAddItemLoadingState extends HomeChefAddItemStates {}
class HomeChefAddItemSuccessState extends HomeChefAddItemStates {

  var value;
  HomeChefAddItemSuccessState(this.value);

}
class HomeChefAddItemErrorState extends HomeChefAddItemStates {
  var error;

  HomeChefAddItemErrorState(this.error);
}

class HomeChefAddItemImagesUpdatedState extends HomeChefAddItemStates {
  final List<File?> images;
  HomeChefAddItemImagesUpdatedState(this.images);
}
class HomeChefAddItemCheckboxPickUpChangedState extends HomeChefAddItemStates {
final bool isChecked;
HomeChefAddItemCheckboxPickUpChangedState(this.isChecked);
}
class HomeChefAddItemCheckboxDeliveryChangedState extends HomeChefAddItemStates {
  final bool isChecked;
  HomeChefAddItemCheckboxDeliveryChangedState(this.isChecked);
}

class HomeChefAddItemDirectSaleChangedState extends HomeChefAddItemStates {
  final bool isDirectSale;
  HomeChefAddItemDirectSaleChangedState(this.isDirectSale);
}

///////////////////////////////////////////////////////////////////////
class HomeChefProfileCategoryInitialState extends HomeChefAddItemStates {}

class HomeChefProfileCategoryLoadingState extends HomeChefAddItemStates {}
class HomeChefProfileCategorySuccessState extends HomeChefAddItemStates {

  var value;
  HomeChefProfileCategorySuccessState(this.value);

}
class HomeChefProfileCategoryErrorState extends HomeChefAddItemStates {
  var error;

  HomeChefProfileCategoryErrorState(this.error);
}