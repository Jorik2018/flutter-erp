// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_items.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<VideoItems> _$videoItemsSerializer = _$VideoItemsSerializer();

class _$VideoItemsSerializer implements StructuredSerializer<VideoItems> {
  @override
  final Iterable<Type> types = const [VideoItems, _$VideoItems];
  @override
  final String wireName = 'VideoItems';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    VideoItems object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(String)),
      'snippet',
      serializers.serialize(
        object.snippet,
        specifiedType: const FullType(VideoSnippet),
      ),
    ];

    return result;
  }

  @override
  VideoItems deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = VideoItemsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'snippet':
          result.snippet.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(VideoSnippet),
                )!
                as VideoSnippet,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$VideoItems extends VideoItems {
  @override
  final String id;
  @override
  final VideoSnippet snippet;

  factory _$VideoItems([void Function(VideoItemsBuilder)? updates]) =>
      (VideoItemsBuilder()..update(updates))._build();

  _$VideoItems._({required this.id, required this.snippet}) : super._();
  @override
  VideoItems rebuild(void Function(VideoItemsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  VideoItemsBuilder toBuilder() => VideoItemsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is VideoItems && id == other.id && snippet == other.snippet;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, snippet.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'VideoItems')
          ..add('id', id)
          ..add('snippet', snippet))
        .toString();
  }
}

class VideoItemsBuilder implements Builder<VideoItems, VideoItemsBuilder> {
  _$VideoItems? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  VideoSnippetBuilder? _snippet;
  VideoSnippetBuilder get snippet => _$this._snippet ??= VideoSnippetBuilder();
  set snippet(VideoSnippetBuilder? snippet) => _$this._snippet = snippet;

  VideoItemsBuilder();

  VideoItemsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _snippet = $v.snippet.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(VideoItems other) {
    _$v = other as _$VideoItems;
  }

  @override
  void update(void Function(VideoItemsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  VideoItems build() => _build();

  _$VideoItems _build() {
    _$VideoItems _$result;
    try {
      _$result =
          _$v ??
          _$VideoItems._(
            id: BuiltValueNullFieldError.checkNotNull(id, r'VideoItems', 'id'),
            snippet: snippet.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'snippet';
        snippet.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'VideoItems',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
