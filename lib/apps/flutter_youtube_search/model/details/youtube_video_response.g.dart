// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'youtube_video_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<YoutubeVideoResponse> _$youtubeVideoResponseSerializer =
    _$YoutubeVideoResponseSerializer();

class _$YoutubeVideoResponseSerializer
    implements StructuredSerializer<YoutubeVideoResponse> {
  @override
  final Iterable<Type> types = const [
    YoutubeVideoResponse,
    _$YoutubeVideoResponse,
  ];
  @override
  final String wireName = 'YoutubeVideoResponse';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    YoutubeVideoResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'items',
      serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, const [
          const FullType(VideoItems),
        ]),
      ),
    ];

    return result;
  }

  @override
  YoutubeVideoResponse deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = YoutubeVideoResponseBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'items':
          result.items.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(VideoItems),
                  ]),
                )!
                as BuiltList<Object?>,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$YoutubeVideoResponse extends YoutubeVideoResponse {
  @override
  final BuiltList<VideoItems> items;

  factory _$YoutubeVideoResponse([
    void Function(YoutubeVideoResponseBuilder)? updates,
  ]) => (YoutubeVideoResponseBuilder()..update(updates))._build();

  _$YoutubeVideoResponse._({required this.items}) : super._();
  @override
  YoutubeVideoResponse rebuild(
    void Function(YoutubeVideoResponseBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  YoutubeVideoResponseBuilder toBuilder() =>
      YoutubeVideoResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is YoutubeVideoResponse && items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'YoutubeVideoResponse',
    )..add('items', items)).toString();
  }
}

class YoutubeVideoResponseBuilder
    implements Builder<YoutubeVideoResponse, YoutubeVideoResponseBuilder> {
  _$YoutubeVideoResponse? _$v;

  ListBuilder<VideoItems>? _items;
  ListBuilder<VideoItems> get items =>
      _$this._items ??= ListBuilder<VideoItems>();
  set items(ListBuilder<VideoItems>? items) => _$this._items = items;

  YoutubeVideoResponseBuilder();

  YoutubeVideoResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(YoutubeVideoResponse other) {
    _$v = other as _$YoutubeVideoResponse;
  }

  @override
  void update(void Function(YoutubeVideoResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  YoutubeVideoResponse build() => _build();

  _$YoutubeVideoResponse _build() {
    _$YoutubeVideoResponse _$result;
    try {
      _$result = _$v ?? _$YoutubeVideoResponse._(items: items.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'YoutubeVideoResponse',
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
