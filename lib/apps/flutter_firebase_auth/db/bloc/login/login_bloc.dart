import 'package:bloc/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';

import 'bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final UserRepository userRepository;

  LoginBloc({required this.userRepository}) : super(const EmptyState()) {
    on<SignInWithCredentials>(_onSignIn);
  }

  Future<void> _onSignIn(
    SignInWithCredentials event,
    Emitter<LoginState> emit,
  ) async {
    emit(const LoadingState());
    try {
      await userRepository.signIn(email: event.email, password: event.password);
      emit(const SuccessState());
    } catch (_) {
      emit(const FailureState());
    }
  }
}
