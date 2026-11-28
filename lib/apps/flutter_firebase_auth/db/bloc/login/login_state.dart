import 'package:equatable/equatable.dart';

sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => const [];
}

class EmptyState extends LoginState {
  const EmptyState();
}

class SubmittedState extends LoginState {
  final String email;
  final String password;
  const SubmittedState({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];

  @override
  String toString() => "SubmittedState";
}

class SuccessState extends LoginState {
  const SuccessState();
  @override
  String toString() => "SuccessState";
}

class FailureState extends LoginState {
  const FailureState();
  @override
  String toString() => "FailureState";
}

class LoadingState extends LoginState {
  const LoadingState();
  @override
  String toString() => "LoadingState";
}
