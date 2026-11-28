import 'package:equatable/equatable.dart';

sealed class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object?> get props => const [];
}

class AppStartedEvent extends AuthenticationEvent {
  const AppStartedEvent();
  @override
  String toString() => "AppStartedEvent";
}

class LoggedInEvent extends AuthenticationEvent {
  const LoggedInEvent();
  @override
  String toString() => "LoggedInEvent";
}

class LoggedOutEvent extends AuthenticationEvent {
  const LoggedOutEvent();
  @override
  String toString() => "LoggedOutEvent";
}
