import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/domain/entities/text_message_entity.dart';

class TextMessageModel extends TextMessageEntity {
  TextMessageModel({
    required String recipientId,
    required String senderId,
    required String senderName,
    String type = 'TEXT',
    required Timestamp time,
    required String message,
    required String receiverName,
  }) : super(
          recipientId,
          senderId,
          senderName,
          type,
          time,
          message,
          receiverName,
        );

  factory TextMessageModel.fromJson(Map<String, dynamic> json) {
    return TextMessageModel(
      recipientId: json['recipientId'] as String,
      message: json['message'] as String,
      time: json['time'] as Timestamp,
      receiverName: json['receiverName'] as String,
      senderId: json['senderId'] as String,
      senderName: json['senderName'] as String,
      type: json['type'] as String? ?? 'TEXT',
    );
  }

  factory TextMessageModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> documentSnapshot,
  ) {
    final data = documentSnapshot.data();
    if (data == null) {
      throw StateError('Message document ${documentSnapshot.id} has no data.');
    }

    return TextMessageModel.fromJson(data);
  }

  Map<String, dynamic> toDocument() {
    return {
      'recipientId': recipientId,
      'senderId': senderId,
      'senderName': senderName,
      'type': type,
      'time': time,
      'message': message,
      'receiverName': receiverName,
    };
  }
}
