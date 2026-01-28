
import 'package:api_project/utilities/enums.dart';
import 'package:equatable/equatable.dart';

class LoginState extends Equatable {
  final LoginStatus status;
  final String username;
  final String password;
  final String error;
  const LoginState({this.status =LoginStatus.initial , this.username  ='', this.password = '', this.error = ''});

  LoginState copyWith({LoginStatus? status, String? username, String? password, String? error}){
    return LoginState(
      status: status ?? this.status,
      username: username ?? this.username,
      password: password ?? this.password,
      error: error ?? this.error
    );
  }

  bool get isLoginValid => username.isNotEmpty && password.isNotEmpty;

  @override
  List<Object?> get props => [status, username, password, error];
}