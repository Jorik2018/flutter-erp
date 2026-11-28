sealed class SearchEvent {
  const SearchEvent();
}

class SearchInitiated extends SearchEvent {
  final String query;

  const SearchInitiated(this.query);
}

class FetchNextPageResult extends SearchEvent {
  const FetchNextPageResult();
}
