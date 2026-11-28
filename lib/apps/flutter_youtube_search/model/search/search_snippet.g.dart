// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_snippet.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<SearchSnippet> _$searchSnippetSerializer =
    _$SearchSnippetSerializer();

class _$SearchSnippetSerializer implements StructuredSerializer<SearchSnippet> {
  @override
  final Iterable<Type> types = const [SearchSnippet, _$SearchSnippet];
  @override
  final String wireName = 'SearchSnippet';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    SearchSnippet object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'publishedAt',
      serializers.serialize(
        object.publishedAt,
        specifiedType: const FullType(String),
      ),
      'channelId',
      serializers.serialize(
        object.channelId,
        specifiedType: const FullType(String),
      ),
      'title',
      serializers.serialize(
        object.title,
        specifiedType: const FullType(String),
      ),
      'description',
      serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      ),
      'thumbnails',
      serializers.serialize(
        object.thumbnails,
        specifiedType: const FullType(Thumbnails),
      ),
    ];

    return result;
  }

  @override
  SearchSnippet deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SearchSnippetBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'publishedAt':
          result.publishedAt =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'channelId':
          result.channelId =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'title':
          result.title =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'description':
          result.description =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
        case 'thumbnails':
          result.thumbnails.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(Thumbnails),
                )!
                as Thumbnails,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$SearchSnippet extends SearchSnippet {
  @override
  final String publishedAt;
  @override
  final String channelId;
  @override
  final String title;
  @override
  final String description;
  @override
  final Thumbnails thumbnails;

  factory _$SearchSnippet([void Function(SearchSnippetBuilder)? updates]) =>
      (SearchSnippetBuilder()..update(updates))._build();

  _$SearchSnippet._({
    required this.publishedAt,
    required this.channelId,
    required this.title,
    required this.description,
    required this.thumbnails,
  }) : super._();
  @override
  SearchSnippet rebuild(void Function(SearchSnippetBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchSnippetBuilder toBuilder() => SearchSnippetBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchSnippet &&
        publishedAt == other.publishedAt &&
        channelId == other.channelId &&
        title == other.title &&
        description == other.description &&
        thumbnails == other.thumbnails;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, publishedAt.hashCode);
    _$hash = $jc(_$hash, channelId.hashCode);
    _$hash = $jc(_$hash, title.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, thumbnails.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchSnippet')
          ..add('publishedAt', publishedAt)
          ..add('channelId', channelId)
          ..add('title', title)
          ..add('description', description)
          ..add('thumbnails', thumbnails))
        .toString();
  }
}

class SearchSnippetBuilder
    implements Builder<SearchSnippet, SearchSnippetBuilder> {
  _$SearchSnippet? _$v;

  String? _publishedAt;
  String? get publishedAt => _$this._publishedAt;
  set publishedAt(String? publishedAt) => _$this._publishedAt = publishedAt;

  String? _channelId;
  String? get channelId => _$this._channelId;
  set channelId(String? channelId) => _$this._channelId = channelId;

  String? _title;
  String? get title => _$this._title;
  set title(String? title) => _$this._title = title;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  ThumbnailsBuilder? _thumbnails;
  ThumbnailsBuilder get thumbnails =>
      _$this._thumbnails ??= ThumbnailsBuilder();
  set thumbnails(ThumbnailsBuilder? thumbnails) =>
      _$this._thumbnails = thumbnails;

  SearchSnippetBuilder();

  SearchSnippetBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _publishedAt = $v.publishedAt;
      _channelId = $v.channelId;
      _title = $v.title;
      _description = $v.description;
      _thumbnails = $v.thumbnails.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchSnippet other) {
    _$v = other as _$SearchSnippet;
  }

  @override
  void update(void Function(SearchSnippetBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchSnippet build() => _build();

  _$SearchSnippet _build() {
    _$SearchSnippet _$result;
    try {
      _$result =
          _$v ??
          _$SearchSnippet._(
            publishedAt: BuiltValueNullFieldError.checkNotNull(
              publishedAt,
              r'SearchSnippet',
              'publishedAt',
            ),
            channelId: BuiltValueNullFieldError.checkNotNull(
              channelId,
              r'SearchSnippet',
              'channelId',
            ),
            title: BuiltValueNullFieldError.checkNotNull(
              title,
              r'SearchSnippet',
              'title',
            ),
            description: BuiltValueNullFieldError.checkNotNull(
              description,
              r'SearchSnippet',
              'description',
            ),
            thumbnails: thumbnails.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'thumbnails';
        thumbnails.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SearchSnippet',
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
