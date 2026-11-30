import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/domain/entities/user_entity.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/domain/usecase/get_useres_usecase.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final GetUsersUseCase usersUseCase;
  StreamSubscription<List<UserEntity>>? _usersSubscription;

  UserCubit({required this.usersUseCase}) : super(const UserInitial());

  void getUsers() {
    if (_usersSubscription != null) return;

    emit(const UserLoading());
    _usersSubscription = usersUseCase.call().listen(
      (users) => emit(UserLoaded(users: users)),
      onError: (Object error, StackTrace stackTrace) {
        if (!isClosed) emit(UserFailure(message: error.toString()));
      },
    );
  }

  @override
  Future<void> close() async {
    await _usersSubscription?.cancel();
    return super.close();
  }
}
