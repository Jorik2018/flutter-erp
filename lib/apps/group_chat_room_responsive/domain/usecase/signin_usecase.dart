

import 'package:flutter_erp/apps/group_chat_room_responsive/domain/repositories/firebase_repository.dart';

class SignInUseCase{
  final FireBaseRepository repository;

  SignInUseCase({required this.repository});

  Future<void> call(String email,String password){
    return repository.signIn(email, password);
  }

}