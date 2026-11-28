// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  headline: json['headline'] as String?,
  status: json['status'] as String?,
  connections: json['connections'] as String?,
  viewProfile: json['viewProfile'] as String?,
  email: json['email'] as String?,
  pass: json['pass'] as String?,
  id: json['id'] as String?,
  photoUrl: json['photoUrl'] as String?,
  name: json['name'] as String?,
  displayName: json['displayName'] as String?,
  bio: json['bio'] as String?,
  followers: json['followers'] as Map<String, dynamic>?,
  following: json['following'] as Map<String, dynamic>?,
  phoneNumber: json['phoneNumber'] as String?,
  token: json['token'] as String?,
  isLogged: json['isLogged'] as bool?,
  firstName: json['firstName'] as String?,
  lastName: json['lastName'] as String?,
  createdAt: (json['createdAt'] as num?)?.toInt(),
  updatedAt: (json['updatedAt'] as num?)?.toInt(),
  isActive: json['isActive'] as bool?,
  dob: (json['dob'] as num?)?.toInt(),
  permisions:
      (json['permisions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  favorites:
      (json['favorites'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
  'email': instance.email,
  'id': instance.id,
  'photoUrl': instance.photoUrl,
  'name': instance.name,
  'displayName': instance.displayName,
  'bio': instance.bio,
  'followers': instance.followers,
  'following': instance.following,
  'phoneNumber': instance.phoneNumber,
  'token': instance.token,
  'isLogged': instance.isLogged,
  'firstName': instance.firstName,
  'lastName': instance.lastName,
  'status': instance.status,
  'createdAt': instance.createdAt,
  'updatedAt': instance.updatedAt,
  'isActive': instance.isActive,
  'dob': instance.dob,
  'permisions': instance.permisions,
  'favorites': instance.favorites,
  'pass': instance.pass,
  'headline': instance.headline,
  'connections': instance.connections,
  'viewProfile': instance.viewProfile,
};
