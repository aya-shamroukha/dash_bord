// ignore_for_file: avoid_print
import 'package:dash_bord/domain/model/user/add_user_model.dart';
import 'package:dash_bord/domain/model/user/update_user_model.dart';
import 'package:dio/dio.dart';

abstract class UserService {
  Future<Map<String, dynamic>> showUser();
  Future<Map<String, dynamic>> searchUser(String name);
  Future<Map<String, dynamic>> changeUserStatus(int id);
  Future<Map<String, dynamic>> deleteUser(int id);
  Future<Map<String, dynamic>> addUser(AddUserModel user);
  Future<Map<String, dynamic>> updateUser(UpdateUserModel user,int id);
}

class UserServiceImpl extends UserService {
  final Dio _dio;
  final String _baseUrl = 'https://baitoty.fawruneg.com/api/v1/dashboard/';

  UserServiceImpl() : _dio = Dio() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.headers = {
      "Connection": "keep-alive",
      "Accept": "application/json",
    };
  }

  @override
  Future<Map<String, dynamic>> showUser() async {
    try {
      final response = await _dio.get('users/index');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error fetching users: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> searchUser(String name) async {
    try {
      final response =
          await _dio.get('users/index', queryParameters: {'name': name});
      print('----------------------------search');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error searching users: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> changeUserStatus(int id) async {
    try {
      final response = await _dio.post('users/status/$id');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error changing user status: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> deleteUser(int id) async {
    try {
      final response = await _dio.delete(
        'users/delete/$id',
      );
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error deleting user: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> addUser(AddUserModel user) async {
    try {
      final response = await _dio.post(
        'users/create',
        data: user.toJson(),
      );
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error adding user: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> updateUser(UpdateUserModel user,id) async {
    try {
      final response = await _dio.post(
        'users/update/$id',
        data: user.toJson(),
      );
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error adding user: $e");
      rethrow;
    }
  }
}
