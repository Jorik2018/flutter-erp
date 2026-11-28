import 'package:bloc/bloc.dart';

import 'package:flutter_erp/apps/flutter_youtube_search/bloc/details/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/youtube_video_error.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';

class DetailsBloc extends Bloc<DetailsEvent, DetailsState> {
  final YoutubeRepository _repository;

  DetailsBloc(this._repository) : super(DetailsState.initial()) {
    on<FetchVideoInfo>(_onFetchVideoInfo);
  }

  void onFetchVideoDetails({required String id}) {
    add(FetchVideoInfo(id: id));
  }

  Future<void> _onFetchVideoInfo(
    FetchVideoInfo event,
    Emitter<DetailsState> emit,
  ) async {
    emit(DetailsState.loading());
    try {
      final video = await _repository.fetchVideoDetails(id: event.id);
      emit(DetailsState.success(video));
    } on YoutubeVideoError catch (error) {
      emit(DetailsState.failure(error.message));
    } on NoSuchVideoException catch (error) {
      emit(DetailsState.failure(error.message));
    } on Exception catch (error) {
      emit(DetailsState.failure(error.toString()));
    }
  }
}
