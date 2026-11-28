import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/bloc/search/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/search_model.dart';

void main() {
  final fixture = File(
    'lib/apps/flutter_youtube_search/test/db/search_result.json',
  ).readAsStringSync();
  final results = YoutubeSearchResult.fromJson(fixture).items;

  test('only the initial factory creates an initial state', () {
    expect(SearchState.initial().isInitial, isTrue);
    expect(SearchState.loading().isInitial, isFalse);
    expect(SearchState.success(results).isInitial, isFalse);
    expect(SearchState.failure('failed').isInitial, isFalse);
  });

  test('only the success factory creates a successful state', () {
    expect(SearchState.initial().isSuccess, isFalse);
    expect(SearchState.loading().isSuccess, isFalse);
    expect(SearchState.success(results).isSuccess, isTrue);
    expect(SearchState.failure('failed').isSuccess, isFalse);
  });
}
