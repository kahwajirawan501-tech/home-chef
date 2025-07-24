import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:home_chef/shared/network/connectivity_cubit/state.dart';


class ConnectivityCubit extends Cubit<ConnectivityState> {
  ConnectivityCubit() : super(ConnectivityInitial()) {
    _init();
  }

  late final StreamSubscription<List<ConnectivityResult>> _subscription;

  void _init() async {
    final initialResult = await Connectivity().checkConnectivity();
    _emitFromResult(initialResult);

    _subscription = Connectivity().onConnectivityChanged.listen(_emitFromResult);
  }

  void _emitFromResult(List<ConnectivityResult> results) {
    if (results.contains(ConnectivityResult.none)) {
      emit(ConnectivityDisconnected());
    } else {
      emit(ConnectivityConnected());
    }
  }
  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
