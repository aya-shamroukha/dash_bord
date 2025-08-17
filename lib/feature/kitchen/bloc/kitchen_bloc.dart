// ignore_for_file: avoid_print

import 'package:dash_bord/domain/service/kitchen_service.dart';
import 'package:dash_bord/feature/kitchen/bloc/kitchen_event.dart';
import 'package:dash_bord/feature/kitchen/bloc/kitchen_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/model/kitchen/all_kitchen_model.dart';
import '../../../domain/model/kitchen/show_kitchen_details_model.dart';

class KitchenBloc extends Bloc<KitchenEvent, KitchenState> {
  KitchenBloc() : super(KitchenInitial()) {
    on<GetAllKitchenEvent>((event, emit) async {
      emit(GetAllKitchenLoadingState());
      try {
        var kitchen = await KitchenServiceImpl().allKitchen();

        List<AllKitchenModel> allkitchen = List.generate(kitchen['data'].length,
            (index) => AllKitchenModel.fromMap((kitchen['data'][index])));
        emit(GetAllKitchenSuccessState(allkitchen));

        // Removed redundant emission of success state
        print('------------------------------------------');
      } catch (e) {
        print(e.toString());
        emit(GetAllKitchenFailedState());
      }
    });
    on<DeleteKitchenEvent>((event, emit) async {
      emit(DeleteKitchenLoadingState());
      try {
        var response = await KitchenServiceImpl().deleteKitchen(event.id);
        if (response['success'] == true) {
          emit(DeleteKitchenSuccessState());
        } else {
          emit(DeleteKitchenFieldState());
        }
      } catch (e) {
        emit(DeleteKitchenFieldState());
      }
    });

    on<AddKitchenEvent>(
      (event, emit) async {
        emit(AddKitchenLoadingState());
        try {
          var response =
              await KitchenServiceImpl().addKitchen(event.kitchenModel);
          if (response['success'] == true) {
            emit(AddKitchenSuccessState());
          } else {
            emit(AddKitchenFieldState());
          }
        } catch (e) {
          emit(AddKitchenFieldState());
        }
      },
    );
    on<UpdateKitchenEvent>(
      (event, emit) async {
        emit(UpdateKitchenLoadingState());
        try {
          final response =
              await KitchenServiceImpl().updateKitchen(event.model, event.id);
          if (response['success'] == true) {
            emit(UpdateKitchenSuccessState());
          } else {
            emit(UpdateKitchenFieldState());
          }
        } catch (e) {
          print(e.toString());
          emit(UpdateKitchenFieldState());
        }
      },
    );
    on<SearchKitchenEvent>((event, emit) async {
      emit(SearchKitchenLoadingState());
      try {
        var search = await KitchenServiceImpl().searchKitchen(event.name);
        List<AllKitchenModel> searchdata = List.generate(search['data'].length,
            (index) => AllKitchenModel.fromMap((search['data'][index])));
        emit(SearchKitchenSuccessState(getKitchen: searchdata));
      } catch (e) {
        emit(SearchKitchenFieldState(error: e.toString()));
      }
    });
    on<ShowKitchenDetailsEvent>(
      (event, emit) async {
        emit(ShowKitchenDetailsLoadingState());
        try {
          final response =
              await KitchenServiceImpl().showKitchenDetails(event.id);
          if (response['success'] == true && response['data'] != null) {
            // The 'show' endpoint returns a single kitchen object, not a list.
            // We parse it and wrap it in a list to match the state's expectation.
            final kitchenDetails = ShowKitchenDetailsModel.fromMap(
                response['data'] as Map<String, dynamic>);
            emit(ShowKitchenDetailsSuccessState(showKitchenDetails: [kitchenDetails]));
          } else {
            emit(ShowKitchenDetailsFieldState());
          }
        } catch (e) {
          print(e.toString());
          emit(ShowKitchenDetailsFieldState());
        }
      },
    );
  }
}
