sealed class DetailsEvent {
  const DetailsEvent();
}

class FetchVideoInfo extends DetailsEvent {
  final String id;

  const FetchVideoInfo({required this.id});
}
