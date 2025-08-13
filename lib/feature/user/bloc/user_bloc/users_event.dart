import 'package:dash_bord/domain/model/user/add_user_model.dart';
import 'package:dash_bord/domain/model/user/update_user_model.dart';

class UsersEvent {}

class GetAllUserEvent extends UsersEvent {}

class SearchUserEvent extends UsersEvent {
  final String name;

  SearchUserEvent({required this.name});
}

class ChangeUserStatusEvent extends UsersEvent {
  final int id;

  ChangeUserStatusEvent({required this.id});
}

class DeleteUserEvent extends UsersEvent {
  final int id;

  DeleteUserEvent({required this.id});
}

class AddUserEvent extends UsersEvent {
  final AddUserModel userModel;

  AddUserEvent({required this.userModel});
}

class UpdateUserEvent extends UsersEvent {
  final UpdateUserModel model;
  final int id;

  UpdateUserEvent({required this.model, required this.id});
}
