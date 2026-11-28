import 'package:equatable/equatable.dart';

sealed class RegistrationState extends Equatable {
  const RegistrationState();

  @override
  List<Object?> get props => const [];
}

class EmptyState extends RegistrationState {
  const EmptyState();
  @override
  String toString() => "EmptyStateRegistration";
}

class FailureState extends RegistrationState {
  const FailureState();

  @override
  String toString() => "FailureState";
}

class SuccessState extends RegistrationState {
  const SuccessState();

  @override
  String toString() => "SuccessState";
}

class SignUpWithCredentialsState extends RegistrationState {
  final String email;
  final String password;
  const SignUpWithCredentialsState({
    required this.email,
    required this.password,
  });
  @override
  List<Object?> get props => [email, password];
  @override
  String toString() => "SignUpWithCredentialsState";
}

class RegistrationLoadingState extends RegistrationState {
  const RegistrationLoadingState();
  @override
  String toString() => "RegistrationLoadingState";
}
