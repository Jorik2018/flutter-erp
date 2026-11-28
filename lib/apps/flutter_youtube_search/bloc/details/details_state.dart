import 'package:built_value/built_value.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';

part 'details_state.g.dart';

abstract class DetailsState
    implements Built<DetailsState, DetailsStateBuilder> {
  bool get isLoading;

  String get error;

  VideoItems? get videoItems;

  bool get isInitial => !isLoading && videoItems == null && error == '';

  bool get isSuccess => !isLoading && videoItems != null && error == '';

  DetailsState._();

  factory DetailsState([
    void Function(DetailsStateBuilder)? updates,
  ]) = _$DetailsState;

  //initial
  //loading
  //success
  //Failure

  factory DetailsState.initial() {
    return DetailsState(
      (b) => b
        ..isLoading = false
        ..videoItems = null
        ..error = '',
    );
  }

  factory DetailsState.loading() {
    return DetailsState(
      (b) => b
        ..isLoading = true
        ..videoItems = null
        ..error = '',
    );
  }

  factory DetailsState.success(VideoItems items) {
    return DetailsState(
      (b) => b
        ..isLoading = false
        ..videoItems.replace(items)
        ..error = '',
    );
  }

  factory DetailsState.failure(String error) {
    return DetailsState(
      (b) => b
        ..isLoading = false
        ..videoItems = null
        ..error = error,
    );
  }
}
