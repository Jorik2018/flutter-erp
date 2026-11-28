import 'package:equatable/equatable.dart';

sealed class AuthenticationState extends Equatable {
  const AuthenticationState();

  @override
  List<Object?> get props => const [];
}

// waiting to see if the user is authenticated or not on app start.
class UnInitializedState extends AuthenticationState {
  const UnInitializedState();
  @override
  String toString() => "UnInitializedState";
}

//notify the bloc user is authenticated
class AuthenticatedState extends AuthenticationState {
  final String? email;
  const AuthenticatedState({this.email});
  @override
  List<Object?> get props => [email];
  @override
  String toString() => "AuthenticatedState";
}

//notify the bloc user is not authenticated
class UnAuthenticatedState extends AuthenticationState {
  const UnAuthenticatedState();
  @override
  String toString() => "UnAuthenticatedState";
}

class LoadingAuthenticationState extends AuthenticationState {
  const LoadingAuthenticationState();
  @override
  String toString() => "LoadingAuthenticationState";
}
