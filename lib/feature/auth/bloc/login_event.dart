import 'package:dash_bord/domain/model/auth/login_model.dart';

class LoginEvent {}

class LoginSuccessEvent extends LoginEvent {
  final LoginModel loginModel;

  LoginSuccessEvent({required this.loginModel});
}
class LogoutsuccessEvent extends LoginEvent{}