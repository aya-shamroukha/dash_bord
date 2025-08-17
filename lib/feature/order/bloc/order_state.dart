import 'package:dash_bord/domain/model/order/show_order_model.dart';

import '../../../domain/model/order/get_order_model.dart';

class OrderState {}

final class OrderInitial extends OrderState {}

//!for get
class GetOrderLoadingState extends OrderState {

}

class GetOrderSuccessState extends OrderState {
    final List<GetOrderModel> order;

  GetOrderSuccessState({required this.order});
}

class GetOrderFieldState extends OrderState {}
//!for show
class ShowOrderLoadingState extends OrderState {

}

class ShowOrderSuccessState extends OrderState {
    final List<ShowOrderModel> order;

  ShowOrderSuccessState({required this.order});
}

class ShowOrderFieldState extends OrderState {}