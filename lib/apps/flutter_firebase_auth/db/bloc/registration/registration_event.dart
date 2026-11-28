import 'package:equatable/equatable.dart';

sealed class RegistrationEvent extends Equatable {
  const RegistrationEvent();

  @override
  List<Object?> get props => const [];
}

class SignUpWithCredentials extends RegistrationEvent {
  final String email;
  final String password;
  const SignUpWithCredentials({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];

  @override
  String toString() =>
      "SignUpWithCredentials - email : $email , password : $password";
}
