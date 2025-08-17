 import 'package:dash_bord/domain/model/kitchen/add_kitchen_model.dart';
import 'package:dash_bord/domain/model/kitchen/update_kitchen_model.dart';

class KitchenEvent {}
class GetAllKitchenEvent extends KitchenEvent{}
class DeleteKitchenEvent extends KitchenEvent {
  final int id;

  DeleteKitchenEvent({required this.id});
}

class AddKitchenEvent extends KitchenEvent {
  final AddKitchenModel kitchenModel;

  AddKitchenEvent({required this.kitchenModel});
}

class UpdateKitchenEvent extends KitchenEvent {
  final UpdateKitchenModel model;
  final int id;

  UpdateKitchenEvent({required this.model, required this.id});
}
class SearchKitchenEvent extends KitchenEvent {
  final String name;

  SearchKitchenEvent({required this.name});
}
class ShowKitchenDetailsEvent extends KitchenEvent {
  final int id;

  ShowKitchenDetailsEvent({required this.id});
}