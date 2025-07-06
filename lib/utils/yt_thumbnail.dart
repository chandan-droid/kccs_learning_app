String getYoutubeThumbnail(String videoUrl) {
  final Uri uri = Uri.parse(videoUrl);
  String? videoId = uri.queryParameters['v'];

  // fallback for youtu.be format
  if (videoId == null && uri.host.contains('youtu.be')) {
    videoId = uri.pathSegments.first;
  }

  return 'https://img.youtube.com/vi/$videoId/hqdefault.jpg';
}
