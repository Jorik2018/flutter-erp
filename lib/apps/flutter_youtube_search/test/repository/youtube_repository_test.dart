import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/network/youtube_data_source.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_result.dart';
import 'package:http/http.dart' as http;

class _FakeYoutubeDataSource extends YoutubeDataSource {
  _FakeYoutubeDataSource() : super(http.Client(), apiKey: 'test-key');

  YoutubeSearchResult? searchResult;
  YoutubeVideoResponse? videoResponse;
  String? lastQuery;
  String? lastPageToken;
  String? lastVideoId;

  @override
  Future<YoutubeSearchResult> searchVideos({
    required String query,
    String pageToken = '',
  }) async {
    lastQuery = query;
    lastPageToken = pageToken;
    return searchResult!;
  }

  @override
  Future<YoutubeVideoResponse> fetchVideosDetails({required String id}) async {
    lastVideoId = id;
    return videoResponse!;
  }
}

void main() {
  String fixture(String name) => File(
    'lib/apps/flutter_youtube_search/test/db/$name.json',
  ).readAsStringSync();

  late _FakeYoutubeDataSource dataSource;
  late YoutubeRepository repository;

  setUp(() {
    dataSource = _FakeYoutubeDataSource();
    repository = YoutubeRepository(dataSource);
  });

  tearDown(() {
    dataSource.client.close();
  });

  test('search returns items and remembers the query and page token', () async {
    final result = YoutubeSearchResult.fromJson(fixture('search_result'));
    dataSource.searchResult = result;

    final items = await repository.searchVideos('birds');

    expect(items, result.items);
    expect(dataSource.lastQuery, 'birds');
    expect(dataSource.lastPageToken, '');

    await repository.fetchNextResultPage();
    expect(dataSource.lastQuery, 'birds');
    expect(dataSource.lastPageToken, result.nextPageToken);
  });

  test('empty search results throw NoSearchResultsException', () async {
    dataSource.searchResult = YoutubeSearchResult.fromJson(
      fixture('search_result_empty'),
    );

    await expectLater(
      repository.searchVideos('unknown'),
      throwsA(isA<NoSearchResultsException>()),
    );
  });

  test(
    'fetching a page before searching throws SearchNotInitiatedException',
    () async {
      await expectLater(
        repository.fetchNextResultPage(),
        throwsA(isA<SearchNotInitiatedException>()),
      );
    },
  );

  test('missing next page token throws NoNextPageTokenException', () async {
    dataSource.searchResult = YoutubeSearchResult.fromJson(
      fixture('search_result_no_next_page'),
    );
    await repository.searchVideos('birds');

    await expectLater(
      repository.fetchNextResultPage(),
      throwsA(isA<NoNextPageTokenException>()),
    );
  });

  test('video details returns the matching response item', () async {
    final response = YoutubeVideoResponse.fromJson(fixture('video_response'));
    dataSource.videoResponse = response;

    final video = await repository.fetchVideoDetails(id: 'video-id');

    expect(video, response.items.first);
    expect(dataSource.lastVideoId, 'video-id');
  });

  test('missing video details throws NoSuchVideoException', () async {
    dataSource.videoResponse = YoutubeVideoResponse.fromJson(
      fixture('video_response_empty'),
    );

    await expectLater(
      repository.fetchVideoDetails(id: 'missing'),
      throwsA(isA<NoSuchVideoException>()),
    );
  });
}
