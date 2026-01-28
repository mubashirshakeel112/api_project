import 'dart:async';
import 'dart:io';

import 'package:api_project/presentation/login/bloc/login_event.dart';
import 'package:api_project/presentation/login/bloc/login_state.dart';
import 'package:api_project/repository/login_repository.dart';
import 'package:api_project/utilities/enums.dart';
import 'package:bloc/bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository _loginRepository = LoginRepository();

  LoginBloc() : super(LoginState()) {
    on<LoginUsername>(_setUsername);
    on<LoginPassword>(_setPassword);
    on<Login>(_login);
  }

  void _setUsername(LoginUsername event, Emitter<LoginState> emit) {
    emit(state.copyWith(status: LoginStatus.initial, username: event.username, error: ''));
  }

  void _setPassword(LoginPassword event, Emitter<LoginState> emit) {
    emit(state.copyWith(status: LoginStatus.initial, password: event.password, error: ''));
  }

  Future<void> _login(Login event, Emitter<LoginState> emit) async {
    emit(state.copyWith(status: LoginStatus.loading));
    try {
      bool isLoggedIn = await _loginRepository.login(state.username, state.password);
      if (isLoggedIn) {
        emit(state.copyWith(status: LoginStatus.success, error: ''));
      } else {
        emit(state.copyWith(status: LoginStatus.failure, error: 'Login Failed'));
      }
    } catch (e) {
      emit(state.copyWith(status: LoginStatus.failure, error: e.toString()));
      // if (e is SocketException) {
      //   emit(state.copyWith(status: LoginStatus.failure, error: 'No Internet Connection'));
      // } else if (e is TimeoutException) {
      //   emit(state.copyWith(status: LoginStatus.failure, error: 'Please Try Again'));
      // } else {
      //   emit(state.copyWith(status: LoginStatus.failure, error: 'Something went wrong'));
      // }
    }
  }
}
