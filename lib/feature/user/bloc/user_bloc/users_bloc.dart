// ignore_for_file: avoid_print, unused_import

import 'package:dash_bord/domain/model/user/user_model.dart';
import 'package:dash_bord/feature/user/bloc/user_bloc/users_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/service/user_service.dart';
import 'users_event.dart';

class UsersBloc extends Bloc<UsersEvent, UsersState> {
  UsersBloc() : super(UsersInitial()) {
    on<GetAllUserEvent>((event, emit) async {
      emit(GetAllUserLoadingState());
      try {
        var user = await UserServiceImpl().showUser();

        List<GetAllUsersModel> alluser = List.generate(user['data'].length,
            (index) => GetAllUsersModel.fromMap((user['data'][index])));
        emit(GetAllUserSuccessState(getuser: alluser));

        // Removed redundant emission of success state
        print('------------------------------------------');
      } catch (e) {
        print(e.toString());
        emit(GetAllUserFieldState());
      }
    });
    on<SearchUserEvent>((event, emit) async {
      emit(SearchUserLoadingState());
      try {
        var search = await UserServiceImpl().searchUser(event.name);
        List<GetAllUsersModel> searchdata = List.generate(search['data'].length,
            (index) => GetAllUsersModel.fromMap((search['data'][index])));
        emit(SearchUserSuccessState(getuser: searchdata));
      } catch (e) {
        emit(SearchUserFieldState(error: e.toString()));
      }
    });
    on<ChangeUserStatusEvent>(
      (event, emit) async {
        emit(ChangeUserStatusLoadingState());
        try {
          var response = await UserServiceImpl().changeUserStatus(event.id);
          if (response['success'] == true) {
            emit(ChangeUserStatusSuccessState());
          } else {
            emit(ChangeUserStatusFieldState());
          }
        } catch (e) {
          emit(ChangeUserStatusFieldState());
        }
      },
    );
    on<DeleteUserEvent>((event, emit) async {
      emit(DeleteUserLoadingState());
      try {
        var response = await UserServiceImpl().deleteUser(event.id);
        if (response['success'] == true) {
          emit(DeleteUserSuccessState());
        } else {
          emit(DeleteUserFieldState());
        }
      } catch (e) {
        emit(DeleteUserFieldState());
      }
    });
    on<AddUserEvent>(
      (event, emit) async {
        emit(AddUserLoadingState());
        try {
          var response = await UserServiceImpl().addUser(event.userModel);
          if (response['success'] == true) {
            emit(AddUserSuccessState());
          } else {
            emit(AddUserFieldState());
          }
        } catch (e) {
          emit(AddUserFieldState());
        }
      },
    );
    on<UpdateUserEvent>(
      (event, emit) async {
        emit(UpdateUserLoadingState());
        try {
          final response =
              await UserServiceImpl().updateUser(event.model, event.id);
          if (response['success'] == true) {
            emit(UpdateUserSuccessState());
          } else {
            emit(UpdateUserFieldState());
          }
        } catch (e) {
          print(e.toString());
          emit(UpdateUserFieldState());
        }
      },
    );
  }
}
