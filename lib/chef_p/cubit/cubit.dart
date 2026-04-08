
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/depositReceiversModel.dart';
import 'package:home_chef/chef_p/cubit/states.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';

class DepositReceiversCubit extends Cubit<DepositReceiversStates> {
  DepositReceiversCubit() : super(DepositReceiversInitialStateStates());

  static DepositReceiversCubit get(context) => BlocProvider.of(context);

  final List<Map<String, String>> value = [
    {
      "fullName": "نور احمد نفيسة",
      "method": "الهرم",
      "phoneNumber": "0987526374"
    },
    {
      "fullName": "نور احمد نفيسة",
      "method": "الفؤاد",
      "phoneNumber": "0937308092"
    }
  ];

   List<DepositReceivers> deposit=[];




  Future<void> getDepositReceivers() async
  {
    emit(GetDepositReceiversLoadingState());
    print("DepositReceiversLoadingState");

    await  DioHelper.getData(
        url: '',
        token:
        CacheHelper.getData(key: "accessToken")
    ).then((value) {
      print(value.data);

      deposit = List<DepositReceivers>.from(
        value.data.map((item) => DepositReceivers.fromJson(item)),
      );

      print("DepositReceiversSuccessState");
      emit(GetDepositReceiversSuccessState());
    }).catchError((error) {
      print(error.toString());
      //int statusCode = error.response?.statusCode ?? -1;
      print("DepositReceiversErrorState");
      emit(GetDepositReceiversErrorState(error));
    });
  }

  Future<void> updateDepositReceivers(
      {required String fullName,required String method,required String phoneNumber}) async {
    emit(UpdateDepositReceiversLoadingState());
    print("UpdateDepositReceiversLoadingState");

    await  DioHelper.postData(
        url: '',
        token:
        CacheHelper.getData(key: "accessToken"),
        data: {

            "fullName": fullName,
            "method": method,
            "phoneNumber":phoneNumber

    }

    ).then((value) {
      print(value.data);

      print("UpdateDeleteDepositReceiversSuccessState");
      emit(UpdateDeleteDepositReceiversSuccessState());
    }).catchError((error) {
      print(error.toString());
      //int statusCode = error.response?.statusCode ?? -1;
      print("UpdateDeleteDepositReceiversErrorState");
      emit(UpdateDeleteDepositReceiversErrorState(error));
    });
  }

  Future<void> DeleteDepositReceivers({required String idDeposit}) async {
    emit(DeleteDepositReceiversLoadingState());
    print("DeleteDepositReceiversLoadingState");

    await  DioHelper.deletePost(
        url: '',
        token:
        CacheHelper.getData(key: "accessToken"),
    ).then((value) {
      print(value.data);

      print("DeleteDepositReceiversSuccessState");
      emit(DeleteDepositReceiversSuccessState());
    }).catchError((error) {
      print(error.toString());
      //int statusCode = error.response?.statusCode ?? -1;
      print("DeleteDepositReceiversErrorState");
      emit(DeleteDepositReceiversErrorState(error));
    });
  }

  Future<void> AddDepositReceivers( {required String fullName,required String method,required String phoneNumber}) async {
    emit(AddDepositReceiversLoadingState());
    print("AddDepositReceiversLoadingState");

    await  DioHelper.postData(
        url: '/user/${CacheHelper.getData(key: "id")}/deposit-receivers',
        token:

        CacheHelper.getData(key: "accessToken"),data:
      {

        "fullName": fullName,
        "method": method,
        "phoneNumber":phoneNumber



    }

    ).then((value) {
      print(value.data);

      print("AddDepositReceiversSuccessState");
      emit(AddDepositReceiversSuccessState());
    }).catchError((error) {
      print(error.toString());
      //int statusCode = error.response?.statusCode ?? -1;
      print("AddDepositReceiversErrorState");
      emit(AddDepositReceiversErrorState(error));
    });
  }

}