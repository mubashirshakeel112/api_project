import 'package:api_project/presentation/profile/bloc/logout_event.dart';
import 'package:api_project/presentation/profile/bloc/logout_state.dart';
import 'package:api_project/services/preferences_service.dart';
import 'package:api_project/utilities/enums.dart';
import 'package:bloc/bloc.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  LogoutBloc() : super(LogoutState()) {
    on<Logout>(_logout);
  }

  Future<void> _logout(Logout event, Emitter<LogoutState> emit) async {
    emit(state.copyWith(status: LogoutStatus.loading));
    try {
      await Future.delayed(Duration(milliseconds: 300));
      bool isLogout = await PreferencesService.clear();
      if (isLogout == true) {
        emit(state.copyWith(status: LogoutStatus.success));
      } else {
        emit(state.copyWith(status: LogoutStatus.failure, error: 'Logout Failed'));
      }
    } catch (e) {
      emit(state.copyWith(status: LogoutStatus.failure, error: e.toString()));
    }
  }
}
