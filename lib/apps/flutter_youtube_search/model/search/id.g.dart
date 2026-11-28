// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'id.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<Id> _$idSerializer = _$IdSerializer();

class _$IdSerializer implements StructuredSerializer<Id> {
  @override
  final Iterable<Type> types = const [Id, _$Id];
  @override
  final String wireName = 'Id';

  @override
  Iterable<Object?> serialize(
    Serializers serializers,
    Id object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = <Object?>[
      'videoId',
      serializers.serialize(
        object.videoId,
        specifiedType: const FullType(String),
      ),
    ];

    return result;
  }

  @override
  Id deserialize(
    Serializers serializers,
    Iterable<Object?> serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = IdBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'videoId':
          result.videoId =
              serializers.deserialize(
                    value,
                    specifiedType: const FullType(String),
                  )!
                  as String;
          break;
      }
    }

    return result.build();
  }
}

class _$Id extends Id {
  @override
  final String videoId;

  factory _$Id([void Function(IdBuilder)? updates]) =>
      (IdBuilder()..update(updates))._build();

  _$Id._({required this.videoId}) : super._();
  @override
  Id rebuild(void Function(IdBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  IdBuilder toBuilder() => IdBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is Id && videoId == other.videoId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, videoId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'Id',
    )..add('videoId', videoId)).toString();
  }
}

class IdBuilder implements Builder<Id, IdBuilder> {
  _$Id? _$v;

  String? _videoId;
  String? get videoId => _$this._videoId;
  set videoId(String? videoId) => _$this._videoId = videoId;

  IdBuilder();

  IdBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _videoId = $v.videoId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(Id other) {
    _$v = other as _$Id;
  }

  @override
  void update(void Function(IdBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  Id build() => _build();

  _$Id _build() {
    final _$result =
        _$v ??
        _$Id._(
          videoId: BuiltValueNullFieldError.checkNotNull(
            videoId,
            r'Id',
            'videoId',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
