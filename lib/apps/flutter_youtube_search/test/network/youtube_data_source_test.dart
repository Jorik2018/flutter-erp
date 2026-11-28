import 'dart:io';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/network/youtube_data_source.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_error.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_result.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  String fixture(String name) => File(
    'lib/apps/flutter_youtube_search/test/db/$name.json',
  ).readAsStringSync();

  http.Response jsonResponse(String body, int statusCode) {
    return http.Response.bytes(
      utf8.encode(body),
      statusCode,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );
  }

  test('search encodes the request and decodes results', () async {
    late Uri requestUri;
    final client = MockClient((request) async {
      requestUri = request.url;
      return jsonResponse(fixture('search_result'), 200);
    });
    final source = YoutubeDataSource(client, apiKey: 'test-key');

    final result = await source.searchVideos(
      query: 'birds & nature',
      pageToken: 'next-page',
    );

    expect(requestUri.path, '/youtube/v3/search');
    expect(requestUri.queryParameters, {
      'part': 'snippet',
      'maxResults': '5',
      'type': 'video',
      'key': 'test-key',
      'q': 'birds & nature',
      'pageToken': 'next-page',
    });
    expect(result, isA<YoutubeSearchResult>());
    expect(result.items, hasLength(2));
    client.close();
  });

  test('search converts API errors into YoutubeSearchError', () async {
    final client = MockClient((_) async => jsonResponse(fixture('error'), 400));
    final source = YoutubeDataSource(client, apiKey: 'test-key');

    await expectLater(
      source.searchVideos(query: 'birds'),
      throwsA(isA<YoutubeSearchError>()),
    );
    client.close();
  });

  test('video details request returns decoded video data', () async {
    late Uri requestUri;
    final client = MockClient((request) async {
      requestUri = request.url;
      return jsonResponse(fixture('video_response'), 200);
    });
    final source = YoutubeDataSource(client, apiKey: 'test-key');

    final result = await source.fetchVideosDetails(id: 'video-id');

    expect(requestUri.path, '/youtube/v3/videos');
    expect(requestUri.queryParameters['part'], 'snippet');
    expect(requestUri.queryParameters['key'], 'test-key');
    expect(requestUri.queryParameters['id'], 'video-id');
    expect(result, isA<YoutubeVideoResponse>());
    expect(result.items, hasLength(1));
    client.close();
  });

  test('missing API key fails before sending a request', () async {
    final client = MockClient((_) async {
      fail('A request should not be sent without an API key.');
    });
    final source = YoutubeDataSource(client, apiKey: '');

    await expectLater(
      source.searchVideos(query: 'birds'),
      throwsA(isA<YoutubeSearchError>()),
    );
    client.close();
  });
}
