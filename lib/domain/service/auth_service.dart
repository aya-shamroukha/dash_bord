import 'package:dash_bord/domain/model/auth/login_model.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthService {
  Future<Map<String, dynamic>> login(LoginModel login);
  Future<Map<String, dynamic>> logout();
}

class AuthServiceImpl extends AuthService {
  final Dio _dio;
  final String _baseUrl = 'https://baitoty.fawruneg.com/api/v1/dashboard/';

  AuthServiceImpl() : _dio = Dio() {
    _dio.options.baseUrl = _baseUrl;
    _dio.options.headers = {
      "Connection": "keep-alive",
      "Accept": "application/json",
    };
  }
  @override
  Future<Map<String, dynamic>> login(LoginModel login) async {
    try {
      final response = await _dio.post('auth/login', data: login.toJson());

      print('API Response: ${response.data}');

      // Check if access_token exists and is not null before storing it
      // The access token is nested under data.access_token in the response
      final data = response.data['data'];
      if (data != null && data is Map && data.containsKey('access_token')) {
        final accessToken = data['access_token'];
        if (accessToken != null && accessToken is String) {
          await getIt.get<SharedPreferences>().setString('token', accessToken);
        } else {
          print(
              'Warning: access_token is null or not a string in response data');
        }
      } else {
        print('Warning: data field is missing or invalid in response');
      }

      return response.data;
    } on DioException catch (e) {
      print("Error during login: $e");
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> logout() async {
    try {
      // Get the stored token
      final token = getIt.get<SharedPreferences>().getString('token');
      
      if (token == null) {
        throw Exception('No token found for logout');
      }

      // Add Authorization header with Bearer token
      final response = await _dio.delete(
        'auth/logout',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );
      
      print('Logout response: ${response.data}');
      
      // Clear the token from storage after successful logout
      await getIt.get<SharedPreferences>().remove('token');
      
      return response.data;
    } on DioException catch (e) {
      print('Error during logout: $e');
      rethrow;
    }
  }
}

final getIt = GetIt.instance;
initgetit() async {
  final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
}
