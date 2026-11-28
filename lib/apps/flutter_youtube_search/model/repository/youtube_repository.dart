import 'package:built_collection/built_collection.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/network/youtube_data_source.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/search_model.dart';

class YoutubeRepository {
  final YoutubeDataSource _youtubeDataSource;
  String? _lastSearchQuery;
  String? _nextPageToken;

  YoutubeRepository(this._youtubeDataSource);

  Future<BuiltList<SearchItems>> searchVideos(String query) async {
    _lastSearchQuery = null;
    _nextPageToken = null;

    final result = await _youtubeDataSource.searchVideos(query: query);
    if (result.items.isEmpty) {
      throw const NoSearchResultsException();
    }

    _lastSearchQuery = query;
    _nextPageToken = result.nextPageToken;
    return result.items;
  }

  Future<BuiltList<SearchItems>> fetchNextResultPage() async {
    final query = _lastSearchQuery;
    if (query == null) {
      throw const SearchNotInitiatedException();
    }

    final pageToken = _nextPageToken;
    if (pageToken == null || pageToken.isEmpty) {
      throw const NoNextPageTokenException();
    }

    final result = await _youtubeDataSource.searchVideos(
      query: query,
      pageToken: pageToken,
    );
    _nextPageToken = result.nextPageToken;
    return result.items;
  }

  Future<VideoItems> fetchVideoDetails({required String id}) async {
    final response = await _youtubeDataSource.fetchVideosDetails(id: id);
    if (response.items.isEmpty) {
      throw const NoSuchVideoException();
    }
    return response.items.first;
  }
}

class NoSearchResultsException implements Exception {
  const NoSearchResultsException();

  String get message => 'No results found.';
}

class SearchNotInitiatedException implements Exception {
  const SearchNotInitiatedException();

  String get message => 'Search for a video before loading another page.';
}

class NoNextPageTokenException implements Exception {
  const NoNextPageTokenException();
}

class NoSuchVideoException implements Exception {
  const NoSuchVideoException();

  String get message => 'Video not found.';
}
