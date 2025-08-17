class OrderEvent {}

class GetOrderEvent extends OrderEvent {}

class ShowOrderEvent extends OrderEvent {
  final int id;

  ShowOrderEvent({required this.id});
}
