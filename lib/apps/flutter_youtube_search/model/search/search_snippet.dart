import 'dart:convert';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/common/thumbnails.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/serializer/serializers.dart';

part 'search_snippet.g.dart';

abstract class SearchSnippet
    implements Built<SearchSnippet, SearchSnippetBuilder> {
  String get publishedAt;
  String get channelId;
  String get title;
  String get description;
  Thumbnails get thumbnails;

  SearchSnippet._();
  factory SearchSnippet([
    void Function(SearchSnippetBuilder)? updates,
  ]) = _$SearchSnippet;

  static Serializer<SearchSnippet> get serializer => _$searchSnippetSerializer;
  String toJson() {
    return json.encode(
      serializers.serializeWith(SearchSnippet.serializer, this),
    );
  }

  static SearchSnippet fromJson(String jsonString) {
    return serializers.deserializeWith(
      SearchSnippet.serializer,
      json.decode(jsonString),
    )!;
  }
}
