

import 'package:flutter_erp/apps/group_chat_room_responsive/domain/repositories/firebase_repository.dart';

class GetCreateCurrentUser{
  final FireBaseRepository fireBaseRepository;

  GetCreateCurrentUser({required this.fireBaseRepository});

  Future<void> call(String email, String name, String profileUrl) async {
    await fireBaseRepository.getCreateCurrentUser(email, name, profileUrl);
  }
}