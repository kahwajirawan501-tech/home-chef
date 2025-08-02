
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_chef/Model/depositReceiversModel.dart';
import 'package:home_chef/chef_p/cubit/states.dart';
import 'package:home_chef/shared/network/local/cache_helper.dart';
import 'package:home_chef/shared/network/remote/dio_helper.dart';

class DepositReceiversCubit extends Cubit<DepositReceiversStates> {
  DepositReceiversCubit() : super(DepositReceiversInitialStateStates());

  static DepositReceiversCubit get(context) => BlocProvider.of(context);


   List<DepositReceivers> deposit=[];




  Future<void> getDepositReceivers() async
  {
    emit(GetDepositReceiversLoadingState());
    print("DepositReceiversLoadingState");

    await  DioHelper.getData(
        url: '/user/deposit-receivers',
        token:
        //"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4MDdhZjY0YTBjNTg2OTljNDQ4MzFjMCIsImZ1bGxOYW1lIjoiTm91cnIgTmEiLCJlbWFpbCI6Im5vdXJuYWZpc2FoMjJAZ21haWwuY29tIiwicm9sZSI6ImNoZWYiLCJpYXQiOjE3NTI4NDAzMDIsImV4cCI6MTc1MjkyNjcwMn0.m3FDo8RlBJmTo8JIC-4LCdPsH2iHEs_lFyuKDXap38g"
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
      print(error.toString());
      print("DepositReceiversErrorState");
      emit(GetDepositReceiversErrorState(error));
    });
  }

  Future<void> updateDepositReceivers(
      {required String fullName,required String method,required String phoneNumber,required String idDeposit}) async {
    emit(UpdateDepositReceiversLoadingState());
    print("UpdateDepositReceiversLoadingState");

    await  DioHelper.putData(
        url: '/user/deposit-receivers/${idDeposit}',
        token:
        //"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4MDdhZjY0YTBjNTg2OTljNDQ4MzFjMCIsImZ1bGxOYW1lIjoiTm91cnIgTmEiLCJlbWFpbCI6Im5vdXJuYWZpc2FoMjJAZ21haWwuY29tIiwicm9sZSI6ImNoZWYiLCJpYXQiOjE3NTI4NDAzMDIsImV4cCI6MTc1MjkyNjcwMn0.m3FDo8RlBJmTo8JIC-4LCdPsH2iHEs_lFyuKDXap38g"
        CacheHelper.getData(key: "accessToken"),
        data: {

            "fullName": fullName,
            "method": method,
            "contactNumber":phoneNumber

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
        url: '/user/deposit-receivers/${idDeposit}',
        token:
        //"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4MDdhZjY0YTBjNTg2OTljNDQ4MzFjMCIsImZ1bGxOYW1lIjoiTm91cnIgTmEiLCJlbWFpbCI6Im5vdXJuYWZpc2FoMjJAZ21haWwuY29tIiwicm9sZSI6ImNoZWYiLCJpYXQiOjE3NTI4NDAzMDIsImV4cCI6MTc1MjkyNjcwMn0.m3FDo8RlBJmTo8JIC-4LCdPsH2iHEs_lFyuKDXap38g"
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

  Future<void> AddDepositReceivers(
      {required String fullName,required String method,required String phoneNumber}) async {
    emit(AddDepositReceiversLoadingState());
    print("AddDepositReceiversLoadingState");

    await  DioHelper.postData(
        url: '/user/deposit-receivers',
        token:
        //"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpZCI6IjY4MDdhZjY0YTBjNTg2OTljNDQ4MzFjMCIsImZ1bGxOYW1lIjoiTm91cnIgTmEiLCJlbWFpbCI6Im5vdXJuYWZpc2FoMjJAZ21haWwuY29tIiwicm9sZSI6ImNoZWYiLCJpYXQiOjE3NTI4NDAzMDIsImV4cCI6MTc1MjkyNjcwMn0.m3FDo8RlBJmTo8JIC-4LCdPsH2iHEs_lFyuKDXap38g"

        CacheHelper.getData(key: "accessToken")
        ,data:
      {

        "fullName": fullName,
        "method": method,
        "contactNumber":phoneNumber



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