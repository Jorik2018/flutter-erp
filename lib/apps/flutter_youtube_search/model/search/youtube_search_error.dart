class YoutubeSearchError implements Exception {
  final String msg;

  const YoutubeSearchError(this.msg);

  @override
  String toString() => msg;
}
