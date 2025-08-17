import '../../../../domain/model/user/user_model.dart';

class UsersState {}

final class UsersInitial extends UsersState {}

class GetAllUserSuccessState extends UsersState {
  final List<GetAllUsersModel> getuser;

  GetAllUserSuccessState({required this.getuser});
}

class GetAllUserFieldState extends UsersState {
  final String? error;
  GetAllUserFieldState({this.error});
}

class GetAllUserLoadingState extends UsersState {}
//!for search
class SearchUserSuccessState extends UsersState {
  final List<GetAllUsersModel> getuser;

  SearchUserSuccessState({required this.getuser});
}

class SearchUserFieldState extends UsersState {
  final String error;

  SearchUserFieldState({required this.error});
}

class SearchUserLoadingState extends UsersState {}
//!for change
class ChangeUserStatusLoadingState extends UsersState {}

class ChangeUserStatusSuccessState extends UsersState {}

class ChangeUserStatusFieldState extends UsersState {}
//!for delete
class DeleteUserLoadingState extends UsersState {}

class DeleteUserSuccessState extends UsersState {}

class DeleteUserFieldState extends UsersState {}
//!for add
class AddUserLoadingState extends UsersState {}

class AddUserSuccessState extends UsersState {}

class AddUserFieldState extends UsersState {}
//!for update
class UpdateUserLoadingState extends UsersState {}

class UpdateUserSuccessState extends UsersState {}

class UpdateUserFieldState extends UsersState {}
