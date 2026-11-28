class YoutubeVideoError implements Exception {
  final String message;

  const YoutubeVideoError(this.message);

  @override
  String toString() => message;
}
