// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'youtube_search_result.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<YoutubeSearchResult> _$youtubeSearchResultSerializer =
    _$YoutubeSearchResultSerializer();

class _$YoutubeSearchResultSerializer
    implements StructuredSerializer<YoutubeSearchResult> {
  @override
  final Iterable<Type> types = const [
    YoutubeSearchResult,
    _$YoutubeSearchResult,
  ];
  @override
  final String wireName = 'YoutubeSearchResult';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    YoutubeSearchResult object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'items',
      serializers.serialize(
        object.items,
        specifiedType: const FullType(BuiltList, const [
          const FullType(SearchItems),
        ]),
      ),
    ];
    Object? value;
    value = object.nextPageToken;
    if (value != null) {
      result
        ..add('nextPageToken')
        ..add(
          serializers.serialize(value, specifiedType: const FullType(String)),
        );
    }
    return result;
  }

  @override
  YoutubeSearchResult deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = YoutubeSearchResultBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'nextPageToken':
          result.nextPageToken =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )
                  as String?;
          break;
        case 'items':
          result.items.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(BuiltList, const [
                    const FullType(SearchItems),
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

class _$YoutubeSearchResult extends YoutubeSearchResult {
  @override
  final String? nextPageToken;
  @override
  final BuiltList<SearchItems> items;

  factory _$YoutubeSearchResult([
    void Function(YoutubeSearchResultBuilder)? updates,
  ]) => (YoutubeSearchResultBuilder()..update(updates))._build();

  _$YoutubeSearchResult._({this.nextPageToken, required this.items})
    : super._();
  @override
  YoutubeSearchResult rebuild(
    void Function(YoutubeSearchResultBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  YoutubeSearchResultBuilder toBuilder() =>
      YoutubeSearchResultBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is YoutubeSearchResult &&
        nextPageToken == other.nextPageToken &&
        items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, nextPageToken.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'YoutubeSearchResult')
          ..add('nextPageToken', nextPageToken)
          ..add('items', items))
        .toString();
  }
}

class YoutubeSearchResultBuilder
    implements Builder<YoutubeSearchResult, YoutubeSearchResultBuilder> {
  _$YoutubeSearchResult? _$v;

  String? _nextPageToken;
  String? get nextPageToken => _$this._nextPageToken;
  set nextPageToken(String? nextPageToken) =>
      _$this._nextPageToken = nextPageToken;

  ListBuilder<SearchItems>? _items;
  ListBuilder<SearchItems> get items =>
      _$this._items ??= ListBuilder<SearchItems>();
  set items(ListBuilder<SearchItems>? items) => _$this._items = items;

  YoutubeSearchResultBuilder();

  YoutubeSearchResultBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _nextPageToken = $v.nextPageToken;
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(YoutubeSearchResult other) {
    _$v = other as _$YoutubeSearchResult;
  }

  @override
  void update(void Function(YoutubeSearchResultBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  YoutubeSearchResult build() => _build();

  _$YoutubeSearchResult _build() {
    _$YoutubeSearchResult _$result;
    try {
      _$result =
          _$v ??
          _$YoutubeSearchResult._(
            nextPageToken: nextPageToken,
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'YoutubeSearchResult',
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
