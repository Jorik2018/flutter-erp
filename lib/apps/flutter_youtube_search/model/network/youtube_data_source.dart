import 'dart:convert';

import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/network/api_key.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_error.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_result.dart';
import 'package:http/http.dart' as http;

const int maxResults = 5;

class YoutubeDataSource {
  final http.Client client;
  final String apiKey;

  YoutubeDataSource(this.client, {String? apiKey})
    : apiKey = apiKey ?? youtubeApiKey;

  Future<YoutubeSearchResult> searchVideos({
    required String query,
    String pageToken = '',
  }) async {
    final uri = Uri.https('www.googleapis.com', '/youtube/v3/search', {
      'part': 'snippet',
      'maxResults': '$maxResults',
      'type': 'video',
      'key': _requireApiKey(),
      'q': query,
      if (pageToken.isNotEmpty) 'pageToken': pageToken,
    });

    final response = await client.get(uri);
    if (response.statusCode == 200) {
      return YoutubeSearchResult.fromJson(response.body);
    }

    throw YoutubeSearchError(_errorMessage(response.body, response.statusCode));
  }

  Future<YoutubeVideoResponse> fetchVideosDetails({required String id}) async {
    final uri = Uri.https('www.googleapis.com', '/youtube/v3/videos', {
      'part': 'snippet',
      'key': _requireApiKey(),
      'id': id,
    });

    final response = await client.get(uri);
    if (response.statusCode == 200) {
      return YoutubeVideoResponse.fromJson(response.body);
    }

    throw YoutubeVideoError(_errorMessage(response.body, response.statusCode));
  }

  String _requireApiKey() {
    if (apiKey.isEmpty) {
      throw YoutubeSearchError(
        'Set YOUTUBE_API_KEY with --dart-define to use YouTube search.',
      );
    }
    return apiKey;
  }

  String _errorMessage(String body, int statusCode) {
    final decoded = jsonDecode(body);
    if (decoded is Map<String, dynamic>) {
      final error = decoded['error'];
      if (error is Map<String, dynamic> && error['message'] is String) {
        return error['message'] as String;
      }
    }
    return 'YouTube request failed (HTTP $statusCode).';
  }
}
