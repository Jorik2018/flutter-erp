import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/bloc/details/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';

void main() {
  final fixture = File(
    'lib/apps/flutter_youtube_search/test/db/video_response.json',
  ).readAsStringSync();
  final video = YoutubeVideoResponse.fromJson(fixture).items.first;

  test('only the initial factory creates an initial state', () {
    expect(DetailsState.initial().isInitial, isTrue);
    expect(DetailsState.loading().isInitial, isFalse);
    expect(DetailsState.success(video).isInitial, isFalse);
    expect(DetailsState.failure('failed').isInitial, isFalse);
  });

  test('only the success factory creates a successful state', () {
    expect(DetailsState.initial().isSuccess, isFalse);
    expect(DetailsState.loading().isSuccess, isFalse);
    expect(DetailsState.success(video).isSuccess, isTrue);
    expect(DetailsState.failure('failed').isSuccess, isFalse);
  });
}
