import 'dart:convert';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/serializer/serializers.dart';

part 'id.g.dart';

abstract class Id implements Built<Id, IdBuilder> {
  String get videoId;

  Id._();
  factory Id([
    void Function(IdBuilder)? updates,
  ]) = _$Id;

  static Serializer<Id> get serializer => _$idSerializer;
  String toJson() {
    return json.encode(serializers.serializeWith(Id.serializer, this));
  }

  static Id fromJson(String jsonString) {
    return serializers.deserializeWith(Id.serializer, json.decode(jsonString))!;
  }
}
