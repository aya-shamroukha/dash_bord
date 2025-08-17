import '../../../domain/model/kitchen/all_kitchen_model.dart';
import '../../../domain/model/kitchen/show_kitchen_details_model.dart';

class KitchenState {}

final class KitchenInitial extends KitchenState {}

class GetAllKitchenSuccessState extends KitchenState {
  final List<AllKitchenModel> kitchens;
  GetAllKitchenSuccessState(this.kitchens);
}

class GetAllKitchenLoadingState extends KitchenState {}

class GetAllKitchenFailedState extends KitchenState {}

//!for delete
class DeleteKitchenLoadingState extends KitchenState {}

class DeleteKitchenSuccessState extends KitchenState {}

class DeleteKitchenFieldState extends KitchenState {}

//!for add
class AddKitchenLoadingState extends KitchenState {}

class AddKitchenSuccessState extends KitchenState {}

class AddKitchenFieldState extends KitchenState {}

//!for update
class UpdateKitchenLoadingState extends KitchenState {}

class UpdateKitchenSuccessState extends KitchenState {}

class UpdateKitchenFieldState extends KitchenState {}

//!for search
class SearchKitchenSuccessState extends KitchenState {
  final List<AllKitchenModel> getKitchen;

  SearchKitchenSuccessState({required this.getKitchen});
}

class SearchKitchenFieldState extends KitchenState {
  final String error;

  SearchKitchenFieldState({required this.error});
}
class SearchKitchenLoadingState extends KitchenState{}
//!for show details
class ShowKitchenDetailsLoadingState extends KitchenState {}

class ShowKitchenDetailsSuccessState extends KitchenState {
  final List<ShowKitchenDetailsModel> showKitchenDetails;

  ShowKitchenDetailsSuccessState({required this.showKitchenDetails});

}

class ShowKitchenDetailsFieldState extends KitchenState {}