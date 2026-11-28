// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'thumbnails.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<Thumbnails> _$thumbnailsSerializer = _$ThumbnailsSerializer();

class _$ThumbnailsSerializer implements StructuredSerializer<Thumbnails> {
  @override
  final Iterable<Type> types = const [Thumbnails, _$Thumbnails];
  @override
  final String wireName = 'Thumbnails';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    Thumbnails object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'default',
      serializers.serialize(
        object.default_,
        specifiedType: const FullType(Thumbnail),
      ),
      'medium',
      serializers.serialize(
        object.medium,
        specifiedType: const FullType(Thumbnail),
      ),
      'high',
      serializers.serialize(
        object.high,
        specifiedType: const FullType(Thumbnail),
      ),
    ];

    return result;
  }

  @override
  Thumbnails deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ThumbnailsBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'default':
          result.default_.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(Thumbnail),
                )!
                as Thumbnail,
          );
          break;
        case 'medium':
          result.medium.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(Thumbnail),
                )!
                as Thumbnail,
          );
          break;
        case 'high':
          result.high.replace(
            serializers.deserialize(
                  value,
                  specifiedType: const FullType(Thumbnail),
                )!
                as Thumbnail,
          );
          break;
      }
    }

    return result.build();
  }
}

class _$Thumbnails extends Thumbnails {
  @override
  final Thumbnail default_;
  @override
  final Thumbnail medium;
  @override
  final Thumbnail high;

  factory _$Thumbnails([void Function(ThumbnailsBuilder)? updates]) =>
      (ThumbnailsBuilder()..update(updates))._build();

  _$Thumbnails._({
    required this.default_,
    required this.medium,
    required this.high,
  }) : super._();
  @override
  Thumbnails rebuild(void Function(ThumbnailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ThumbnailsBuilder toBuilder() => ThumbnailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Thumbnails &&
        default_ == other.default_ &&
        medium == other.medium &&
        high == other.high;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, default_.hashCode);
    _$hash = $jc(_$hash, medium.hashCode);
    _$hash = $jc(_$hash, high.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'Thumbnails')
          ..add('default_', default_)
          ..add('medium', medium)
          ..add('high', high))
        .toString();
  }
}

class ThumbnailsBuilder implements Builder<Thumbnails, ThumbnailsBuilder> {
  _$Thumbnails? _$v;

  ThumbnailBuilder? _default_;
  ThumbnailBuilder get default_ => _$this._default_ ??= ThumbnailBuilder();
  set default_(ThumbnailBuilder? default_) => _$this._default_ = default_;

  ThumbnailBuilder? _medium;
  ThumbnailBuilder get medium => _$this._medium ??= ThumbnailBuilder();
  set medium(ThumbnailBuilder? medium) => _$this._medium = medium;

  ThumbnailBuilder? _high;
  ThumbnailBuilder get high => _$this._high ??= ThumbnailBuilder();
  set high(ThumbnailBuilder? high) => _$this._high = high;

  ThumbnailsBuilder();

  ThumbnailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _default_ = $v.default_.toBuilder();
      _medium = $v.medium.toBuilder();
      _high = $v.high.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Thumbnails other) {
    _$v = other as _$Thumbnails;
  }

  @override
  void update(void Function(ThumbnailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Thumbnails build() => _build();

  _$Thumbnails _build() {
    _$Thumbnails _$result;
    try {
      _$result =
          _$v ??
          _$Thumbnails._(
            default_: default_.build(),
            medium: medium.build(),
            high: high.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'default_';
        default_.build();
        _$failedField = 'medium';
        medium.build();
        _$failedField = 'high';
        high.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'Thumbnails',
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
