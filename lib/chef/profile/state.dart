import 'dart:io';

abstract class HomeChefProfileStates {}

class HomeChefProfileInitialState extends HomeChefProfileStates {}

class HomeChefProfileLoadingState extends HomeChefProfileStates {}
class HomeChefProfileSuccessState extends HomeChefProfileStates {

  var value;
  HomeChefProfileSuccessState(this.value);

}
class HomeChefProfileErrorState extends HomeChefProfileStates {
  var error;

  HomeChefProfileErrorState(this.error);
}
class HomeChefProfileImageUpdatedState extends HomeChefProfileStates {
  final File image;
  HomeChefProfileImageUpdatedState(this.image);
}

///////////////////////////////////////////////////////////////////////
class HomeChefProfileCategoryInitialState extends HomeChefProfileStates {}

class HomeChefProfileCategoryLoadingState extends HomeChefProfileStates {}
class HomeChefProfileCategorySuccessState extends HomeChefProfileStates {

  var value;
  HomeChefProfileCategorySuccessState(this.value);

}
class HomeChefProfileCategoryErrorState extends HomeChefProfileStates {
  var error;

  HomeChefProfileCategoryErrorState(this.error);
}

///////////////////////////////////////////////////////////////////////
class HomeChefProfileMealInitialState extends HomeChefProfileStates {}

class HomeChefProfileMealLoadingState extends HomeChefProfileStates {}
class HomeChefProfileMealSuccessState extends HomeChefProfileStates {

  var value;
  HomeChefProfileMealSuccessState(this.value);

}
class HomeChefProfileMealErrorState extends HomeChefProfileStates {
  var error;

  HomeChefProfileMealErrorState(this.error);
}

///////////////////////////////////////////////////////////////////////
class HomeChefEditProfileInitialState extends HomeChefProfileStates {}

class HomeChefEditProfileLoadingState extends HomeChefProfileStates {}
class HomeChefEditProfileSuccessState extends HomeChefProfileStates {

  var value;
  HomeChefEditProfileSuccessState(this.value);

}
class HomeChefEditProfileErrorState extends HomeChefProfileStates {
  var error;

  HomeChefEditProfileErrorState(this.error);
}
///////////////////////////////////////////////////////////////////////
class HomeChefDeleteMealLoadingState extends HomeChefProfileStates {
  final String mealId;
  HomeChefDeleteMealLoadingState(this.mealId);
}

class HomeChefDeleteMealSuccessState extends HomeChefProfileStates {
  final String mealId;
  HomeChefDeleteMealSuccessState(this.mealId);
}

class HomeChefDeleteMealErrorState extends HomeChefProfileStates {
  final String mealId;
  final String error;
  HomeChefDeleteMealErrorState(this.mealId, this.error);
}
////////////////////////////////////
class HomeChefUpdateMealLoadingState extends HomeChefProfileStates {
  final String mealId;
  HomeChefUpdateMealLoadingState(this.mealId);
}

class HomeChefUpdateMealSuccessState extends HomeChefProfileStates {
  final String mealId;
  HomeChefUpdateMealSuccessState(this.mealId);
}

class HomeChefUpdateMealErrorState extends HomeChefProfileStates {
  final String mealId;
  final String error;
  HomeChefUpdateMealErrorState(this.mealId, this.error);
}