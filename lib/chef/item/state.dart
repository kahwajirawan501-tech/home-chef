import 'dart:io';

abstract class HomeChefAddItemStates {}

class HomeChefAddItemInitialState extends HomeChefAddItemStates {}
class HomeChefAddItemLoadingState extends HomeChefAddItemStates {}
class HomeChefAddItemSuccessState extends HomeChefAddItemStates {
  final dynamic value;
  HomeChefAddItemSuccessState(this.value);
}
class HomeChefAddItemErrorState extends HomeChefAddItemStates {
  final dynamic error;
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

// ----- Categories (لو حاب تفصلهم بملف آخر أفضل) -----
class HomeChefProfileCategoryInitialState extends HomeChefAddItemStates {}
class HomeChefProfileCategoryLoadingState extends HomeChefAddItemStates {}
class HomeChefProfileCategorySuccessState extends HomeChefAddItemStates {
  final dynamic value;
  HomeChefProfileCategorySuccessState(this.value);
}
class HomeChefProfileCategoryErrorState extends HomeChefAddItemStates {
  final dynamic error;
  HomeChefProfileCategoryErrorState(this.error);
}

// ----- Reset (نسخة واحدة فقط) -----
class HomeChefAddItemResetState extends HomeChefAddItemStates {
  final List<File?> images;
  final bool isCheckedPickUp;
  final bool isCheckedDelivery;
  final bool isDirectSale;

  HomeChefAddItemResetState({
    required this.images,
    required this.isCheckedPickUp,
    required this.isCheckedDelivery,
    required this.isDirectSale,
  });
}
