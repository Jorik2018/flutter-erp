

import 'package:flutter_erp/apps/group_chat_room_responsive/domain/entities/text_message_entity.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/domain/repositories/firebase_repository.dart';

class GetMessagesUseCase {
  final FireBaseRepository repository;

  GetMessagesUseCase({required this.repository});

  Stream<List<TextMessageEntity>> call() => repository.getMessages();

}