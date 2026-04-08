import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/chef/Home/state.dart';
import 'package:home_chef/chef/Home/stateReview.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import '../Model/reviewModel.dart';

class ChefReviewsCubit extends Cubit<ChefReviewsStates> {
  ChefReviewsCubit() : super(ChefReviewsInitialState());

  static ChefReviewsCubit get(context) => BlocProvider.of(context);

  ReviewsResponse? reviewsData;

  Future<void> fetchChefReviews(String chefId) async {
    emit(ChefReviewsLoadingState());
    try {
      final token = CacheHelper.getData(key: 'accessToken');

      final res = await DioHelper.getData(
        url: 'review/chef/$chefId',
        token: token,
      );

      final data = ReviewsResponse.fromJson(
        Map<String, dynamic>.from(res.data),
      );

      reviewsData = data;
      emit(ChefReviewsSuccessState(data));
    } catch (e) {
      emit(ChefReviewsErrorState('فشل في جلب التقييمات: $e'));
    }
  }
}
