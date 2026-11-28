import 'package:equatable/equatable.dart';

sealed class LoginEvent extends Equatable {
  const LoginEvent();
}

class SignInWithCredentials extends LoginEvent {
  final String email;
  final String password;
  const SignInWithCredentials({required this.email, required this.password});
  @override
  List<Object?> get props => [email, password];
  @override
  String toString() => "SignInWithCredentials";
}
