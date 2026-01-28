import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();
  @override
  List<Object?> get props => [];
}

class LoginUsername extends LoginEvent {
  final String username;

  const LoginUsername(this.username);

  @override
  List<Object?> get props => [username];
}

class LoginPassword extends LoginEvent {
  final String password;

  const LoginPassword(this.password);

  @override
  List<Object?> get props => [password];
}

class Login extends LoginEvent {}
