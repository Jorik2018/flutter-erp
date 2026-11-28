import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/bloc/details/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/youtube_video_error.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/search_model.dart';
import 'package:built_collection/built_collection.dart';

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

  late DetailsBloc detailsBloc;
  late _FakeYoutubeRepository repository;

  setUp(() {
    repository = _FakeYoutubeRepository();
    detailsBloc = DetailsBloc(repository);
  });

  tearDown(() async {
    await detailsBloc.close();
  });

  test('DetailsBloc starts in the initial state', () {
    expect(detailsBloc.state, DetailsState.initial());
  });

  test('fetching details emits loading then video details', () async {
    final video = YoutubeVideoResponse.fromJson(
      fixture('video_response'),
    ).items.first;
    repository.onFetchDetails = (id) async {
      expect(id, '9emx__jxcTE');
      return video;
    };
    final expectation = expectLater(
      detailsBloc.stream,
      emitsInOrder([DetailsState.loading(), DetailsState.success(video)]),
    );

    detailsBloc.onFetchVideoDetails(id: '9emx__jxcTE');

    await expectation;
  });

  test('fetch errors are emitted as failure states', () async {
    repository.onFetchDetails = (_) async {
      throw const YoutubeVideoError('video unavailable');
    };
    final expectation = expectLater(
      detailsBloc.stream,
      emitsInOrder([
        DetailsState.loading(),
        DetailsState.failure('video unavailable'),
      ]),
    );

    detailsBloc.onFetchVideoDetails(id: 'invalid');

    await expectation;
  });
}
