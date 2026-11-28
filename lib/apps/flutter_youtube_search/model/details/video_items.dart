import 'dart:convert';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/video_snippet.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/serializer/serializers.dart';

part 'video_items.g.dart';

abstract class VideoItems implements Built<VideoItems, VideoItemsBuilder> {
  //Fields
  String get id;
  VideoSnippet get snippet;

  VideoItems._();
  factory VideoItems([
    void Function(VideoItemsBuilder)? updates,
  ]) = _$VideoItems;

  static Serializer<VideoItems> get serializer => _$videoItemsSerializer;
  String toJson() {
    return json.encode(serializers.serializeWith(VideoItems.serializer, this));
  }

  static VideoItems fromJson(String jsonString) {
    return serializers.deserializeWith(
      VideoItems.serializer,
      json.decode(jsonString),
    )!;
  }
}
