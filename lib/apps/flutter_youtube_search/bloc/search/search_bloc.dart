import 'package:bloc/bloc.dart';

import 'package:flutter_erp/apps/flutter_youtube_search/bloc/search/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/youtube_search_error.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final YoutubeRepository _searchRepository;

  SearchBloc(this._searchRepository) : super(SearchState.initial()) {
    on<SearchInitiated>(_onSearchInitiated);
    on<FetchNextPageResult>(_onFetchNextPageResult);
  }

  void onSearchInitiated(String query) => add(SearchInitiated(query.trim()));

  void onFetchNextPageResult() => add(const FetchNextPageResult());

  Future<void> _onSearchInitiated(
    SearchInitiated event,
    Emitter<SearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(SearchState.initial());
      return;
    }

    emit(SearchState.loading());
    try {
      final result = await _searchRepository.searchVideos(event.query);
      emit(SearchState.success(result));
    } on YoutubeSearchError catch (error) {
      emit(SearchState.failure(error.msg));
    } on NoSearchResultsException catch (error) {
      emit(SearchState.failure(error.message));
    } on Exception catch (error) {
      emit(SearchState.failure(error.toString()));
    }
  }

  Future<void> _onFetchNextPageResult(
    FetchNextPageResult event,
    Emitter<SearchState> emit,
  ) async {
    try {
      final nextPageResult = await _searchRepository.fetchNextResultPage();
      final allResults = state.searchResult.rebuild(
        (items) => items.addAll(nextPageResult),
      );
      emit(SearchState.success(allResults));
    } on SearchNotInitiatedException catch (error) {
      emit(SearchState.failure(error.message));
    } on NoNextPageTokenException {
      emit(state.rebuild((state) => state..hasReachedEndOfResults = true));
    } on YoutubeSearchError catch (error) {
      emit(SearchState.failure(error.msg));
    } on Exception catch (error) {
      emit(SearchState.failure(error.toString()));
    }
  }
}
