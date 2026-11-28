// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_state.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SearchState extends SearchState {
  @override
  final bool isLoading;
  @override
  final BuiltList<SearchItems> searchResult;
  @override
  final String error;
  @override
  final bool hasReachedEndOfResults;

  factory _$SearchState([void Function(SearchStateBuilder)? updates]) =>
      (SearchStateBuilder()..update(updates))._build();

  _$SearchState._({
    required this.isLoading,
    required this.searchResult,
    required this.error,
    required this.hasReachedEndOfResults,
  }) : super._();
  @override
  SearchState rebuild(void Function(SearchStateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SearchStateBuilder toBuilder() => SearchStateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SearchState &&
        isLoading == other.isLoading &&
        searchResult == other.searchResult &&
        error == other.error &&
        hasReachedEndOfResults == other.hasReachedEndOfResults;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, isLoading.hashCode);
    _$hash = $jc(_$hash, searchResult.hashCode);
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, hasReachedEndOfResults.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SearchState')
          ..add('isLoading', isLoading)
          ..add('searchResult', searchResult)
          ..add('error', error)
          ..add('hasReachedEndOfResults', hasReachedEndOfResults))
        .toString();
  }
}

class SearchStateBuilder implements Builder<SearchState, SearchStateBuilder> {
  _$SearchState? _$v;

  bool? _isLoading;
  bool? get isLoading => _$this._isLoading;
  set isLoading(bool? isLoading) => _$this._isLoading = isLoading;

  ListBuilder<SearchItems>? _searchResult;
  ListBuilder<SearchItems> get searchResult =>
      _$this._searchResult ??= ListBuilder<SearchItems>();
  set searchResult(ListBuilder<SearchItems>? searchResult) =>
      _$this._searchResult = searchResult;

  String? _error;
  String? get error => _$this._error;
  set error(String? error) => _$this._error = error;

  bool? _hasReachedEndOfResults;
  bool? get hasReachedEndOfResults => _$this._hasReachedEndOfResults;
  set hasReachedEndOfResults(bool? hasReachedEndOfResults) =>
      _$this._hasReachedEndOfResults = hasReachedEndOfResults;

  SearchStateBuilder();

  SearchStateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _isLoading = $v.isLoading;
      _searchResult = $v.searchResult.toBuilder();
      _error = $v.error;
      _hasReachedEndOfResults = $v.hasReachedEndOfResults;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SearchState other) {
    _$v = other as _$SearchState;
  }

  @override
  void update(void Function(SearchStateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SearchState build() => _build();

  _$SearchState _build() {
    _$SearchState _$result;
    try {
      _$result =
          _$v ??
          _$SearchState._(
            isLoading: BuiltValueNullFieldError.checkNotNull(
              isLoading,
              r'SearchState',
              'isLoading',
            ),
            searchResult: searchResult.build(),
            error: BuiltValueNullFieldError.checkNotNull(
              error,
              r'SearchState',
              'error',
            ),
            hasReachedEndOfResults: BuiltValueNullFieldError.checkNotNull(
              hasReachedEndOfResults,
              r'SearchState',
              'hasReachedEndOfResults',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'searchResult';
        searchResult.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SearchState',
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
