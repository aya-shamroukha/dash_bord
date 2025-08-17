import 'package:dio/dio.dart';

abstract class OrderService {
  Future<Map<String, dynamic>> getOrder();
   Future<Map<String, dynamic>> showOrder(int id);
    Future<Map<String, dynamic>> statistics();
}

class OrderServiceImpl extends OrderService {
    final Dio _dio;
  final String _baseUrl = 'https://baitoty.fawruneg.com/api/v1/dashboard/';

  OrderServiceImpl() : _dio = Dio() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.headers = {
      "Connection": "keep-alive",
      "Accept": "application/json",
    };
  }
  @override
  Future<Map<String, dynamic>> getOrder() async{
    try {
      final response = await _dio.get('orders/index');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error fetching all kitchens: $e");
      rethrow;
    }
  }
  
  @override
  Future<Map<String, dynamic>> showOrder(int id)async {
      try {
      final response = await _dio.get('orders/show/$id');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error fetching all kitchens: $e");
      rethrow;
    }
  }
  
  @override
  Future<Map<String, dynamic>> statistics() async{
     try {
      final response = await _dio.get('statistics/index');
      print(response.data);
      return response.data;
    } on DioException catch (e) {
      print("Error fetching all kitchens: $e");
      rethrow;
    }
  }
}
