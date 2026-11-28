import 'dart:convert';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/serializer/serializers.dart';

part 'thumbnail.g.dart';

abstract class Thumbnail implements Built<Thumbnail, ThumbnailBuilder> {
  String get url;

  int get width;

  int get height;

  Thumbnail._();

  factory Thumbnail([
    void Function(ThumbnailBuilder)? updates,
  ]) = _$Thumbnail;

  static Serializer<Thumbnail> get serializer => _$thumbnailSerializer;

  String toJson() {
    return json.encode(serializers.serializeWith(Thumbnail.serializer, this));
  }

  static Thumbnail fromJson(String jsonString) {
    return serializers.deserializeWith(
      Thumbnail.serializer,
      json.decode(jsonString),
    )!;
  }
}
