// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'details_state.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$DetailsState extends DetailsState {
  @override
  final bool isLoading;
  @override
  final String error;
  @override
  final VideoItems? videoItems;

  factory _$DetailsState([void Function(DetailsStateBuilder)? updates]) =>
      (DetailsStateBuilder()..update(updates))._build();

  _$DetailsState._({
    required this.isLoading,
    required this.error,
    this.videoItems,
  }) : super._();
  @override
  DetailsState rebuild(void Function(DetailsStateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  DetailsStateBuilder toBuilder() => DetailsStateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is DetailsState &&
        isLoading == other.isLoading &&
        error == other.error &&
        videoItems == other.videoItems;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isLoading.hashCode);
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, videoItems.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'DetailsState')
          ..add('isLoading', isLoading)
          ..add('error', error)
          ..add('videoItems', videoItems))
        .toString();
  }
}

class DetailsStateBuilder
    implements Builder<DetailsState, DetailsStateBuilder> {
  _$DetailsState? _$v;

  bool? _isLoading;
  bool? get isLoading => _$this._isLoading;
  set isLoading(bool? isLoading) => _$this._isLoading = isLoading;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  VideoItemsBuilder? _videoItems;
  VideoItemsBuilder get videoItems =>
      _$this._videoItems ??= VideoItemsBuilder();
  set videoItems(VideoItemsBuilder? videoItems) =>
      _$this._videoItems = videoItems;

  DetailsStateBuilder();

  DetailsStateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isLoading = $v.isLoading;
      _error = $v.error;
      _videoItems = $v.videoItems?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(DetailsState other) {
    _$v = other as _$DetailsState;
  }

  @override
  void update(void Function(DetailsStateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  DetailsState build() => _build();

  _$DetailsState _build() {
    _$DetailsState _$result;
    try {
      _$result =
          _$v ??
          _$DetailsState._(
            isLoading: BuiltValueNullFieldError.checkNotNull(
              isLoading,
              r'DetailsState',
              'isLoading',
            ),
            error: BuiltValueNullFieldError.checkNotNull(
              error,
              r'DetailsState',
              'error',
            ),
            videoItems: _videoItems?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'videoItems';
        _videoItems?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'DetailsState',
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
