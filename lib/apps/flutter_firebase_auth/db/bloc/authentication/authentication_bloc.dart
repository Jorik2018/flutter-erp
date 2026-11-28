import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';

import 'bloc.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final UserRepository userRepository;
  late final StreamSubscription<User?> _authSubscription;

  AuthenticationBloc({required this.userRepository})
    : super(const UnInitializedState()) {
    on<AppStartedEvent>(_onAppStarted);
    on<LoggedInEvent>(_onLoggedIn);
    on<LoggedOutEvent>(_onLoggedOut);
    _authSubscription = userRepository.authStateChanges.listen((user) {
      add(user == null ? const LoggedOutEvent() : const LoggedInEvent());
    });
  }

  void _onAppStarted(AppStartedEvent event, Emitter<AuthenticationState> emit) {
    final user = userRepository.currentUser;
    emit(
      user == null
          ? const UnAuthenticatedState()
          : AuthenticatedState(email: user.email),
    );
  }

  void _onLoggedIn(LoggedInEvent event, Emitter<AuthenticationState> emit) {
    emit(AuthenticatedState(email: userRepository.currentUser?.email));
  }

  Future<void> _onLoggedOut(
    LoggedOutEvent event,
    Emitter<AuthenticationState> emit,
  ) async {
    await userRepository.signOut();
    emit(const UnAuthenticatedState());
  }

  @override
  Future<void> close() async {
    await _authSubscription.cancel();
    await super.close();
  }
}
