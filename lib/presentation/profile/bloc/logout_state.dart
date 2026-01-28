import 'package:api_project/utilities/enums.dart';
import 'package:equatable/equatable.dart';

class LogoutState extends Equatable {
  final LogoutStatus status;
  final String error;

  const LogoutState({this.status = LogoutStatus.initial, this.error = ''});

  LogoutState copyWith({LogoutStatus? status, String? error}) {
    return LogoutState(status: status ?? this.status, error: error ?? this.error);
  }

  @override
  List<Object?> get props => [status, error];
}
