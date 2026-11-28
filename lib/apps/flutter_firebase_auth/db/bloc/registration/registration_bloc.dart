import 'package:bloc/bloc.dart';
import 'package:flutter_erp/apps/flutter_firebase_auth/db/repository/user_repository.dart';

import 'bloc.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final UserRepository userRepository;

  RegistrationBloc({required this.userRepository}) : super(const EmptyState()) {
    on<SignUpWithCredentials>(_onSignUp);
  }

  Future<void> _onSignUp(
    SignUpWithCredentials event,
    Emitter<RegistrationState> emit,
  ) async {
    emit(const RegistrationLoadingState());
    try {
      await userRepository.signUp(email: event.email, password: event.password);
      emit(const SuccessState());
    } catch (_) {
      emit(const FailureState());
    }
  }
}
