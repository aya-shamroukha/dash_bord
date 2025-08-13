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

class SearchUserSuccessState extends UsersState {
  final List<GetAllUsersModel> getuser;

  SearchUserSuccessState({required this.getuser});
}

class SearchUserFieldState extends UsersState {
  final String error;

  SearchUserFieldState({required this.error});
}

class SearchUserLoadingState extends UsersState {}

class ChangeUserStatusLoadingState extends UsersState {}

class ChangeUserStatusSuccessState extends UsersState {}

class ChangeUserStatusFieldState extends UsersState {}

class DeleteUserLoadingState extends UsersState {}

class DeleteUserSuccessState extends UsersState {}

class DeleteUserFieldState extends UsersState {}

class AddUserLoadingState extends UsersState {}

class AddUserSuccessState extends UsersState {}

class AddUserFieldState extends UsersState {}

class UpdateUserLoadingState extends UsersState {}

class UpdateUserSuccessState extends UsersState {}

class UpdateUserFieldState extends UsersState {}
