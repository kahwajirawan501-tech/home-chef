
import '../Model/reviewModel.dart';

abstract class ChefReviewsStates {}

class ChefReviewsInitialState extends ChefReviewsStates {}

class ChefReviewsLoadingState extends ChefReviewsStates {}

class ChefReviewsSuccessState extends ChefReviewsStates {
  final ReviewsResponse data;
  ChefReviewsSuccessState(this.data);
}

class ChefReviewsErrorState extends ChefReviewsStates {
  final String message;
  ChefReviewsErrorState(this.message);
}
