

import 'package:dash_bord/domain/model/order/statistics_model.dart';
import 'package:dash_bord/feature/order/bloc/main_dash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/service/order_service.dart';
import 'main_dash_event.dart';

class MainDashBloc extends Bloc<MainDashEvent, MainDashState> {
  MainDashBloc() : super(MainDashInitial()) {
    on<GetMainDashEvent>((event, emit) async{
   emit(MainDashLoading());
      try {
        var meal = await OrderServiceImpl().statistics();
        final statistics =
            StatisticsModel.fromMap(meal['data'] as Map<String, dynamic>);
        emit(MainDashSuccess(model: statistics));

        // Removed redundant emission of success state
        print('------------------------------------------');
      } catch (e) {
        print(e.toString());
        emit(MainDashError());
      }
    });
  }
}
