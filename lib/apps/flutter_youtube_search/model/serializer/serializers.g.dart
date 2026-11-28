// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'serializers.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializers _$serializers =
    (Serializers().toBuilder()
          ..add(Id.serializer)
          ..add(SearchItems.serializer)
          ..add(SearchSnippet.serializer)
          ..add(Thumbnail.serializer)
          ..add(Thumbnails.serializer)
          ..add(VideoItems.serializer)
          ..add(VideoSnippet.serializer)
          ..add(YoutubeSearchResult.serializer)
          ..add(YoutubeVideoResponse.serializer)
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(SearchItems)]),
            () => ListBuilder<SearchItems>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(String)]),
            () => ListBuilder<String>(),
          )
          ..addBuilderFactory(
            const FullType(BuiltList, const [const FullType(VideoItems)]),
            () => ListBuilder<VideoItems>(),
          ))
        .build();

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
