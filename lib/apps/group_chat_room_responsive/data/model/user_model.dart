import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_erp/apps/group_chat_room_responsive/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  UserModel({
    required String name,
    required String email,
    required String uid,
    required String profileUrl,
  })
      : super(name, email, uid, profileUrl);

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String,
      profileUrl: json['profileUrl'] as String,
      email: json['email'] as String,
      uid: json['uid'] as String,
    );
  }

  factory UserModel.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> documentSnapshot,
  ) {
    final data = documentSnapshot.data();
    if (data == null) {
      throw StateError('User document ${documentSnapshot.id} has no data.');
    }

    return UserModel.fromJson(data);
  }

  Map<String, dynamic> toDocument() {
    return {
      'name': name,
      'uid': uid,
      'email': email,
      'profileUrl': profileUrl,
    };
  }
}
