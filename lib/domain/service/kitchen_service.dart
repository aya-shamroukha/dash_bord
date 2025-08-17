// ignore_for_file: avoid_print

import 'package:dash_bord/domain/model/kitchen/add_kitchen_model.dart';
import 'package:dash_bord/domain/model/kitchen/update_kitchen_model.dart';
import 'package:dio/dio.dart';

abstract class KitchenService {
  Future<Map<String, dynamic>> allKitchen();
  Future<Map<String, dynamic>> updateKitchen(UpdateKitchenModel update, int id);
  Future<Map<String, dynamic>> addKitchen(AddKitchenModel add);
  Future<Map<String, dynamic>> deleteKitchen(int id);
  Future<Map<String, dynamic>> searchKitchen(String name);
  Future<Map<String, dynamic>> showKitchenDetails(int id);
}

class KitchenServiceImpl extends KitchenService {
  final Dio _dio;
  final String _baseUrl = 'https://baitoty.fawruneg.com/api/v1/dashboard/';

  KitchenServiceImpl() : _dio = Dio() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.headers = {
      "Connection": "keep-alive",
      "Accept": "application/json",
    };
  }

  @override
  Future<Map<String, dynamic>> allKitchen() async {
    try {
      final response = await _dio.get('kitchens/index');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error fetching all kitchens: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> addKitchen(AddKitchenModel add) async {
    try {
      final response = await _dio.post('kitchens/create', data: add.toMap());
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error adding kitchen: $e");
      if (e.response != null) {
        print("Server response: ${e.response?.data}");
      }
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> deleteKitchen(int id) async {
    try {
      final response = await _dio.delete('kitchens/delete/$id');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error deleting kitchen with id $id: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> updateKitchen(
      UpdateKitchenModel update, int id) async {
    try {
      final response =
          await _dio.post('kitchens/update/$id', data: update.toJson());
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error updating kitchen with id $id: $e");
      if (e.response != null) {
        print("Server response: ${e.response?.data}");
      }
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> searchKitchen(String name) async {
    try {
      final response =
          await _dio.get('kitchens/index', queryParameters: {'name': name});
      print('----------------------------search');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error searching kitchens with name '$name': $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> showKitchenDetails(int id) async {
    try {
      final response = await _dio.get('kitchens/show/$id');
      print('----------------------------search');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error showing kitchen details for id $id: $e");
      rethrow;
    }
  }
}
