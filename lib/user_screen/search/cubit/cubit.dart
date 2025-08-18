
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/chef_by_categories_Model.dart';
import 'package:home_chef/Model/meals_by_categories_Model.dart';
import 'package:home_chef/Model/suggestedChef.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';
import 'package:home_chef/user_screen/search/cubit/states.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit() : super(SearchInitialStateStates());

  static SearchCubit get(context) => BlocProvider.of(context);

  List<MealsByCategoriesModel> suggestedMealsModel = [];
  // for get chefs by categories
  Future<void> getChefsSuggested() async {
    emit(SuggestedChefLoadingState());
    print("SuggestedChefLoadingState");
    await  DioHelper.getData(
      url: '/meals/suggestions',
      token: CacheHelper.getData(key: "accessToken"),

    ).then((value) {

      suggestedMealsModel = List<MealsByCategoriesModel>.from(
        value.data.map((item) => MealsByCategoriesModel.fromJson(item)),
      );

      print("SuggestedChefSuccessState");
      emit(SuggestedChefSuccessState());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("SuggestedChefErrorState");
      emit(SuggestedChefErrorState(message));
    });
  }



  List<MealsByCategoriesModel>searchMeals=[];
  List<ChefByCategoriesModel>searchChef=[];
  Future<void> getSearch({required searchText,required String type}) async {
      searchMeals.clear();
    emit(SearchChefOrDishesLoadingState());
    print("SearchChefOrDishesLoadingState");
    await  DioHelper.getData(
      url: '/meals/search',
      query: {
        'query': searchText,
        'type':type

        // ✅ هذا هو المفتاح المهم
      },
    ).then((value) {
      if(type=="meal")
      searchMeals = List<MealsByCategoriesModel>.from(
        value.data.map((item) => MealsByCategoriesModel.fromJson(item)),
      );
      if(type=="chef")
      {
        searchChef = List<ChefByCategoriesModel>.from(
          value.data.map((item) => ChefByCategoriesModel.fromJson(item)),
        );
      }
      print("SearchChefOrDishesSuccessState");
      emit(SearchChefOrDishesSuccessState());
    }).catchError((error) {
      String message = 'Unexpected error occurred';

      if (error.response != null && error.response?.data != null) {
        message = error.response?.data['message'] ?? message;
      }
      print("SearchChefOrDishesErrorState");
      emit(SearchChefOrDishesErrorState(message));
    });
  }

}