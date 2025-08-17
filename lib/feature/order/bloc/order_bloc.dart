import 'package:dash_bord/domain/model/order/show_order_model.dart';
import 'package:dash_bord/domain/service/order_service.dart';
import 'package:dash_bord/feature/order/bloc/order_event.dart';
import 'package:dash_bord/feature/order/bloc/order_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/model/order/get_order_model.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(OrderInitial()) {
    on<GetOrderEvent>((event, emit) async {
      emit(GetOrderLoadingState());
      try {
        var order = await OrderServiceImpl().getOrder();

        List<GetOrderModel> getorder = List.generate(order['data'].length,
            (index) => GetOrderModel.fromMap((order['data'][index])));
        emit(GetOrderSuccessState(order: getorder));

        // Removed redundant emission of success state
        print('------------------------------------------');
      } catch (e) {
        print(e.toString());
        emit(GetOrderFieldState());
      }
    });
      on<ShowOrderEvent>((event, emit) async {
      emit(ShowOrderLoadingState());
      try {
        var order = await OrderServiceImpl().showOrder(event.id);

        final showOrder = ShowOrderModel.fromMap(
                order['data'] as Map<String, dynamic>);
        emit(ShowOrderSuccessState(order: [showOrder]));

        // Removed redundant emission of success state
        print('------------------------------------------');
      } catch (e) {
        print(e.toString());
        emit(ShowOrderFieldState());
      }
    });
  }
}
