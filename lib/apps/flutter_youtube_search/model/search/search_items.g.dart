// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_items.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<SearchItems> _$searchItemsSerializer = _$SearchItemsSerializer();

class _$SearchItemsSerializer implements StructuredSerializer<SearchItems> {
  @override
  final Iterable<Type> types = const [SearchItems, _$SearchItems];
  @override
  final String wireName = 'SearchItems';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    SearchItems object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'id',
      serializers.serialize(object.id, specifiedType: const FullType(Id)),
      'snippet',
      serializers.serialize(
        object.snippet,
        specifiedType: const FullType(SearchSnippet),
      ),
    ];

    return result;
  }

  @override
  SearchItems deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchItemsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'id':
          result.id.replace(
            serializers.deserialize(value, specifiedType: const FullType(Id))!
                as Id,
          );
          break;
        case 'snippet':
          result.snippet.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(SearchSnippet),
                )!
                as SearchSnippet,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$SearchItems extends SearchItems {
  @override
  final Id id;
  @override
  final SearchSnippet snippet;

  factory _$SearchItems([void Function(SearchItemsBuilder)? updates]) =>
      (SearchItemsBuilder()..update(updates))._build();

  _$SearchItems._({required this.id, required this.snippet}) : super._();
  @override
  SearchItems rebuild(void Function(SearchItemsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchItemsBuilder toBuilder() => SearchItemsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchItems && id == other.id && snippet == other.snippet;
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
    return (newBuiltValueToStringHelper(r'SearchItems')
          ..add('id', id)
          ..add('snippet', snippet))
        .toString();
  }
}

class SearchItemsBuilder implements Builder<SearchItems, SearchItemsBuilder> {
  _$SearchItems? _$v;

  IdBuilder? _id;
  IdBuilder get id => _$this._id ??= IdBuilder();
  set id(IdBuilder? id) => _$this._id = id;

  SearchSnippetBuilder? _snippet;
  SearchSnippetBuilder get snippet =>
      _$this._snippet ??= SearchSnippetBuilder();
  set snippet(SearchSnippetBuilder? snippet) => _$this._snippet = snippet;

  SearchItemsBuilder();

  SearchItemsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id.toBuilder();
      _snippet = $v.snippet.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchItems other) {
    _$v = other as _$SearchItems;
  }

  @override
  void update(void Function(SearchItemsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchItems build() => _build();

  _$SearchItems _build() {
    _$SearchItems _$result;
    try {
      _$result =
          _$v ?? _$SearchItems._(id: id.build(), snippet: snippet.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'id';
        id.build();
        _$failedField = 'snippet';
        snippet.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SearchItems',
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
