import 'package:dash_bord/domain/service/auth_service.dart';
import 'package:dash_bord/feature/auth/bloc/login_event.dart';
import 'package:dash_bord/feature/auth/bloc/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSuccessEvent>((event, emit) async {
      emit(LoginLoadingState());
      try {
        var response = await AuthServiceImpl().login(event.loginModel);
        // Check if the response contains an access token, indicating successful login
        // The access token is nested under data.access_token in the response
        if (response.containsKey('data') &&
            response['data'] is Map &&
            response['data'].containsKey('access_token') &&
            response['data']['access_token'] != null) {
          print('Login successful, emitting LoginSuccessState');
          emit(LoginSuccessState());
        } else {
          print('Login failed, emitting LoginFieldState. Response: $response');
          emit(LoginFieldState());
        }
      } catch (e) {
        print('Error during login: $e');
        emit(LoginFieldState());
      }
    });
    on<LogoutsuccessEvent>(
      (event, emit) async{
          try {
              emit(LogoutLoadingState());
        var response = await AuthServiceImpl().logout();
          emit(LogoutSuccessState());}
          catch(e){
              emit(LogoutFieldState());
          }
      },
    );
  }
}
