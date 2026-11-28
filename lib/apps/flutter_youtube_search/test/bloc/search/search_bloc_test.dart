import 'dart:io';

import 'package:built_collection/built_collection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/bloc/search/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/search_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_error.dart';

class _FakeYoutubeRepository implements YoutubeRepository {
  Future<BuiltList<SearchItems>> Function(String query)? onSearch;
  Future<BuiltList<SearchItems>> Function()? onFetchNextPage;
  Future<VideoItems> Function(String id)? onFetchDetails;

  @override
  Future<BuiltList<SearchItems>> searchVideos(String query) {
    return onSearch!(query);
  }

  @override
  Future<BuiltList<SearchItems>> fetchNextResultPage() {
    return onFetchNextPage!();
  }

  @override
  Future<VideoItems> fetchVideoDetails({required String id}) {
    return onFetchDetails!(id);
  }
}

void main() {
  String fixture(String name) => File(
    'lib/apps/flutter_youtube_search/test/db/$name.json',
  ).readAsStringSync();

  late SearchBloc searchBloc;
  late _FakeYoutubeRepository repository;

  setUp(() {
    repository = _FakeYoutubeRepository();
    searchBloc = SearchBloc(repository);
  });

  tearDown(() async {
    await searchBloc.close();
  });

  test('SearchBloc starts in the initial state', () {
    expect(searchBloc.state, SearchState.initial());
  });

  test('empty query returns to the initial state without searching', () async {
    final expectation = expectLater(
      searchBloc.stream,
      emits(SearchState.initial()),
    );

    searchBloc.onSearchInitiated('   ');

    await expectation;
  });

  test('search emits loading then results and trims the query', () async {
    final result = YoutubeSearchResult.fromJson(fixture('search_result')).items;
    repository.onSearch = (query) async {
      expect(query, 'birds');
      return result;
    };
    final expectation = expectLater(
      searchBloc.stream,
      emitsInOrder([SearchState.loading(), SearchState.success(result)]),
    );

    searchBloc.onSearchInitiated('  birds  ');

    await expectation;
  });

  test('search failures are emitted as failure states', () async {
    repository.onSearch = (_) async {
      throw const YoutubeSearchError('request failed');
    };
    final expectation = expectLater(
      searchBloc.stream,
      emitsInOrder([
        SearchState.loading(),
        SearchState.failure('request failed'),
      ]),
    );

    searchBloc.onSearchInitiated('birds');

    await expectation;
  });

  test('next-page results are appended to current results', () async {
    final firstPage = YoutubeSearchResult.fromJson(
      fixture('search_result'),
    ).items;
    final secondPage = firstPage;
    repository.onSearch = (_) async => firstPage;
    repository.onFetchNextPage = () async => secondPage;
    final firstExpectation = expectLater(
      searchBloc.stream,
      emitsInOrder([SearchState.loading(), SearchState.success(firstPage)]),
    );
    searchBloc.onSearchInitiated('birds');
    await firstExpectation;

    final combined = BuiltList<SearchItems>([...firstPage, ...secondPage]);
    final nextPageExpectation = expectLater(
      searchBloc.stream,
      emits(SearchState.success(combined)),
    );
    searchBloc.onFetchNextPageResult();

    await nextPageExpectation;
  });
}
