
import 'package:flutter/material.dart';
import '../models/video_model.dart';

class SearchQueryProvider extends ChangeNotifier {
  List<Video> allVideos = [];
  List<Video> filteredVideos = [];

  void setVideos(List<Video> videos) {
    allVideos = videos;
    filteredVideos = videos;
    notifyListeners();
  }

  void search(String query) {
    if (query.isEmpty) {
      filteredVideos = allVideos;
    } else {
      final lowerQuery = query.toLowerCase();
      filteredVideos = allVideos.where((video) {
        return video.title.toLowerCase().contains(lowerQuery) ||
            video.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
      }).toList();
    }
    notifyListeners();
  }
}
